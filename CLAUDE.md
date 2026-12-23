# CLAUDE.md

The home of the [Host39 organization page](https://github.com/host39), its brand kit and its brand policy.

| Path | What it is |
| --- | --- |
| `profile/README.md` | The organization page |
| `docs/diagram/build.py` | Draws the repository map. The SVG files are its output, so never edit them by hand |
| `docs/brand/` | Logo, colors and product kits |
| `docs/product/` | What the page is for, and [coverage](docs/product/coverage.md) |
| `security/` | The [security scans](security/README.md) that the repositories share |
| `docs/template.md` | Which shared conventions apply |

## Rules

- List every public Host39 repository except templates and this one. Never name a private repository.
- Check a description or an arrow against the repository's README, docs and code. Draw what is planned as a dashed arrow.
- Keep the map, the list below it and the tables in agreement.
- Links in the profile are absolute, because GitHub shows it outside this repository.
- No license badge on the profile.
- No em-dashes. Title case headings, compact tables.

## Checks

```sh
python3 docs/diagram/build.py
npx --yes markdownlint-cli@0.50.1 "**/*.md"
```
