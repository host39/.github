#!/usr/bin/env bash
# Scans a checkout: Gitleaks (secrets), Trivy (packages, Dockerfiles), Checkov (workflows,
# Ansible, Helm, Kubernetes and Terraform) and Semgrep (code).
#   code.sh <repository> <base commit>  prints what is new since the base and fails on it
#   code.sh <repository>                scans everything and prints counts, details go to $OUT
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd)
REPO=$(cd "$1" && pwd)
base=${2:-}
OUT=${OUT:-$(mktemp -d)}
chmod 777 "$OUT"
export REPO OUT
failed=()

run() { docker compose --progress quiet -f "$here/compose.yml" run --rm -T "$@"; }
check() { # name command...
  echo "::group::$1"
  "${@:2}" || failed+=("$1")
  echo "::endgroup::"
}

trivy=(trivy fs --quiet --scanners "vuln,misconfig" --severity "HIGH,CRITICAL" --ignore-unfixed
  --skip-dirs "**/node_modules,**/target")
[[ ! -f "$REPO/.trivyignore.yaml" ]] || trivy+=(--ignorefile .trivyignore.yaml)
# Skipped: a tidy-up rule for Ansible blocks, and inputs of manually started workflows.
checkov=(checkov -d . --quiet --compact --skip-download --skip-check "CKV2_ANSIBLE_3,CKV_GHA_7"
  --framework github_actions ansible kubernetes helm terraform)
semgrep=(semgrep semgrep scan --config p/default --metrics off)

if [[ -n "$base" ]]; then
  check Gitleaks run gitleaks git --redact --no-banner -v --log-opts "$base..HEAD" .
  check Trivy run "${trivy[@]}" --exit-code 1 .
  check Checkov run "${checkov[@]}"
  check Semgrep run "${semgrep[@]}" --severity ERROR --error --baseline-commit "$base"
  ((${#failed[@]} == 0)) || { echo "::error::Findings or errors from: ${failed[*]}"; exit 1; }
  exit 0
fi

check Gitleaks run gitleaks git --redact --no-banner --exit-code 0 -f json -r /out/gitleaks.json .
check Trivy run "${trivy[@]}" -f json -o /out/trivy.json .
check Checkov run "${checkov[@]}" --soft-fail -o json --output-file-path /out
check Semgrep run "${semgrep[@]}" --json -o /out/semgrep.json
((${#failed[@]} == 0)) || { echo "::error::Did not finish: ${failed[*]}"; exit 1; }
"$here/summary.sh" "Code scans" "$OUT"
