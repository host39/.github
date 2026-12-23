#!/usr/bin/env bash
# Prints how often each rule matched, never where: logs of public repositories are public.
set -euo pipefail
out=$2

rows() { # tool file jq-program
  [[ -s "$out/$2" ]] || return 0
  jq -rs --arg tool "$1" "[.[] | $3] | group_by(.) | .[] | \"| \(\$tool) | \(.[0][0]) | \(.[0][1]) | \(length) |\"" \
    "$out/$2"
}

{
  echo "## $1"
  echo
  echo "| Tool | Severity | Rule | Findings |"
  echo "| --- | --- | --- | --- |"
  rows Gitleaks gitleaks.json '.[] | ["review", .RuleID]'
  rows Trivy trivy.json '.Results[]? | (.Vulnerabilities[]? | [.Severity, .VulnerabilityID]), (.Misconfigurations[]? | [.Severity, .ID])'
  rows Checkov results_json.json 'if type == "array" then .[] else . end | .results?.failed_checks[]? | ["review", .check_id]'
  rows Semgrep semgrep.json '.results[] | [.extra.severity, (.check_id | split(".") | last)]'
  rows ZAP zap-pages.json '.site[]? | .alerts[] | [.riskdesc, .name]'
  rows "ZAP API" zap-api.json '.site[]? | .alerts[] | [.riskdesc, .name]'
  rows Nuclei nuclei.jsonl '[.info.severity, ."template-id"]'
  [[ ! -s "$out/ffuf.json" ]] || jq -r '"| ffuf | review | Paths that answer | \(.results | length) |"' "$out/ffuf.json"
  [[ ! -s "$out/nmap.txt" ]] ||
    echo "| Nmap | review | Open ports: $(grep -oE '[0-9]+/open' "$out/nmap.txt" | cut -d/ -f1 | paste -sd' ') | $(grep -oE '[0-9]+/open' "$out/nmap.txt" | wc -l) |"
  echo
  echo "Run the same script on your computer to see where."
} | tee -a "${GITHUB_STEP_SUMMARY:-/dev/null}"
