# Security Scans

One copy of the scans that the repositories run in GitHub Actions. Every scanner runs in a container pinned by digest, except Nmap and ffuf, which come from the runner's package manager.

| Action | Runs | Scanners |
| --- | --- | --- |
| `security/code` | On every pull request, about a minute. Fails on what the pull request adds | Gitleaks, Trivy, Checkov, Semgrep |
| `security/code` without `base` | By hand. Scans the whole repository and its history, and counts what it finds | The same |
| `security/web` | By hand, before a release. Builds the server, starts it with an empty database and scans it | Nmap, ffuf, OWASP ZAP, Nuclei |

The web scans run on a container network without internet access, so they can only reach the server they started. They do not sign in, so they cover what an anonymous visitor reaches.

Logs of public repositories are public. The runs by hand therefore print how often a rule matched, not where.

## Run on Your Computer

Needs Docker with Compose, Git, `jq`, and for the web scans also `curl`, `nmap` and `ffuf`.

```sh
OUT=/tmp/code security/code.sh ../taskies        # everything, details in /tmp/code
security/code.sh ../taskies origin/main          # only what this branch adds
OUT=/tmp/web security/web.sh ../taskies          # start the server and scan it
```

## When a Finding Is Wrong

| Scanner | Where to say so |
| --- | --- |
| Gitleaks | A `gitleaks:allow` comment on the line |
| Semgrep | A `nosemgrep: <rule>` comment on the line, with the reason |
| Trivy | `.trivyignore.yaml` in the repository, with the path and a `statement` |
| Checkov | `skip-path` or `skip-check` in `.checkov.yaml` in the repository |

## Licenses

| Tool | License |
| --- | --- |
| [Gitleaks](https://github.com/gitleaks/gitleaks), [ffuf](https://github.com/ffuf/ffuf), [Nuclei](https://github.com/projectdiscovery/nuclei) and its [templates](https://github.com/projectdiscovery/nuclei-templates), [SecLists](https://github.com/danielmiessler/SecLists) | MIT |
| [Trivy](https://github.com/aquasecurity/trivy), [Checkov](https://github.com/bridgecrewio/checkov), [OWASP ZAP](https://github.com/zaproxy/zaproxy) | Apache 2.0 |
| [Semgrep](https://github.com/semgrep/semgrep) | LGPL 2.1. Its rules, downloaded at each run, are under the [Semgrep Rules License](https://semgrep.dev/legal/rules-license) |
| [Nmap](https://nmap.org) | Nmap Public Source License |

Nothing here is copied from them: the scans download and run the tools.
