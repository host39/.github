#!/usr/bin/env bash
# Builds a repository's server, starts it next to an empty Postgres on a network without internet
# access, and scans it with Nmap (https://nmap.org), ffuf, OWASP ZAP and Nuclei. Prints counts,
# details go to $OUT.
#   web.sh <repository>
# DOCKERFILE   the server's Dockerfile (apps/api/Dockerfile)
# APP_ENV      its environment file (apps/api/.env.sample)
# EXTRA_ENV    lines that replace some of that file
# PORT         its port (3000)
# MIGRATE      arguments that make the image migrate the database, when the server does not
# APP_IMAGE    an image that is already built, instead of DOCKERFILE
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
cd "$1"
OUT=${OUT:-$(mktemp -d)}
APP_ENV=$PWD/${APP_ENV:-apps/api/.env.sample}
PORT=${PORT:-3000}
[[ ! -f scripts/init-local-db.sql ]] || export INIT_SQL=$PWD/scripts/init-local-db.sql
TEMPLATES=$(mktemp -d)
# Only the sign-in library can make this one. It is thrown away with the scan's database.
opaque="opaque-v1:WSw6lCyyEEoHyikgt6hWSW033-5axKpy4QWJ1qzT1a5bCf5kzdEXv0u7a6vjDeCTLe49zMWiX5eRwSX0"
opaque+="gw7ttvORLrbRslVGBMpL4pa36zFGaCeT5N3KEMiE0BZQCtMB_kVfN2y4Cv2Y__Bh7NAEhfM30T20zxf4f4xF8OODS1w"
# A later line wins over an earlier one, and an empty setting does not hide a default.
{
  key=$(openssl rand -base64 32)
  echo "SECRET_KEY=$key"
  echo "AUTH_ENCRYPTION_KEY=$(tr '+/' '-_' <<<"$key" | tr -d '=')"
  echo "AUTH_SETUP_TOKEN=$(openssl rand -hex 32)"
  echo "AUTH_OPAQUE_SETUP=$opaque"
  [[ ! -f "$APP_ENV" ]] || grep -vE '^[A-Z_]+=$' "$APP_ENV"
  printf '\n%s\n' "${EXTRA_ENV:-}"
} >"$TEMPLATES/app.env"
APP_ENV=$TEMPLATES/app.env
DB_NAME=$(sed -n 's/^DB_NAME=//p' "$APP_ENV" | tail -1)
chmod 777 "$OUT"
export OUT APP_ENV DB_NAME TEMPLATES

compose() { docker compose --progress quiet -f "$here/compose.yml" "$@"; }
trap 'compose down --volumes >/dev/null 2>&1; rm -rf -- "$TEMPLATES"' EXIT

if [[ -z "${APP_IMAGE:-}" ]]; then
  export APP_IMAGE=security-scan-app
  echo "::group::Build the server"
  DOCKERFILE=${DOCKERFILE:-apps/api/Dockerfile}
  if grep -qs '^docs = ' "${DOCKERFILE%/*}/Cargo.toml"; then
    # Published images leave the OpenAPI document out, but ZAP learns the routes from it. The
    # server's own build is the last one in the file.
    sed -zE 's/(.*)--no-default-features/\1--features docs --no-default-features/' "$DOCKERFILE"
  else
    cat "$DOCKERFILE"
  fi | docker build -f - -t "$APP_IMAGE" .
  echo "::endgroup::"
fi

[[ -z "$DB_NAME" ]] || compose up -d --wait db
# shellcheck disable=SC2086 # Several arguments.
[[ -z "${MIGRATE:-}" ]] || compose run --rm -T app $MIGRATE
compose up -d app
host=$(docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' "$(compose ps -aq app)")
for _ in $(seq 60); do
  curl -s -o /dev/null "http://$host:$PORT/" && break
  sleep 1
done
curl -s -o /dev/null "http://$host:$PORT/" || { compose logs --tail 30 app; exit 1; }

echo "::group::Nmap"
nmap -sT -p- -T4 "$host" -oG "$OUT/nmap.txt"
echo "::endgroup::"

echo "::group::ffuf"
list=https://raw.githubusercontent.com/danielmiessler/SecLists/d3d6b5508b08e469e2e59560e6251b9f0fbf10f3/Discovery/Web-Content/common.txt
curl -fsSL -o "$TEMPLATES/words.txt" "$list"
ffuf -s -ac -w "$TEMPLATES/words.txt" -u "http://$host:$PORT/FUZZ" -o "$OUT/ffuf.json" >/dev/null
echo "::endgroup::"

echo "::group::OWASP ZAP"
compose run --rm -T zap zap-baseline.py -t "http://app:$PORT" -J zap-pages.json -I -s
if curl -fsS "http://$host:$PORT/doc" 2>/dev/null | jq -e .openapi >/dev/null 2>&1; then
  compose run --rm -T zap zap-api-scan.py -t "http://app:$PORT/doc" -f openapi -J zap-api.json -I -s
fi
echo "::endgroup::"

echo "::group::Nuclei"
curl -fsSL https://github.com/projectdiscovery/nuclei-templates/archive/refs/heads/main.tar.gz |
  tar -xz -C "$TEMPLATES" --strip-components 1
chmod -R a+rX "$TEMPLATES"
compose run --rm -T nuclei -u "http://app:$PORT" -t /templates/http -t /templates/javascript \
  -t /templates/network -severity "low,medium,high,critical" -disable-update-check -no-interactsh \
  -silent -no-color -jsonl-export /out/nuclei.jsonl >/dev/null
echo "::endgroup::"

[[ "$(docker inspect -f '{{.State.Running}}' "$(compose ps -aq app)")" == true ]] ||
  { echo "::error::The server stopped during the scan"; exit 1; }
"$here/summary.sh" "Web scans" "$OUT"
