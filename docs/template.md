# Shared Conventions

This repository holds the organization page, the brand kit and policy pages. It has no application, so the shared app template is not used to scaffold it. Only its repository-wide conventions apply.

| Convention | Here |
| --- | --- |
| Agent instructions | `CLAUDE.md`, with `AGENTS.md` pointing to it |
| Editor settings and ignored files | `.editorconfig`, `.gitignore` |
| Markdown rules | `.markdownlint.json`, title case headings and compact tables |
| CI | `.github/workflows/checks.yml` lints Markdown and checks that the map is current |
| Dependency updates | Dependabot for GitHub Actions |
| Product documents | `docs/product/` |
| Rust, web, database, contracts, container image, Husky | Not applicable, there is no code to build |
