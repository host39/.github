# Requirements Coverage

Where each part of the [requirements](requirements.md) is met. The [profile](../../profile/README.md) is the organization page.

| Requirement | Covered by |
| --- | --- |
| Find a tool from a plain description, one click to its repository | Tables in the profile, grouped by use |
| Show the relationships a newcomer would miss | The [map](../diagram/repositories-light.svg) and the list below it (#3) |
| Tell required dependencies from optional integrations | "How It Fits Together" in the profile. Dashed arrows are planned or wait for a release |
| Every public non-template repository, no private ones | Tables in the profile. This repository is left out, as it only holds the page |
| Shared foundations | RSAuth, named as a library of another account. Templates are left out |
| No homelab, AGPL or other license badge | Removed from the profile. The "open source" badge went too, as several repositories use a noncommercial license |
| "Where do I install it?" | "Start here" column, linking each repository's own guide |

## Where the Code Differs From the Plan

Checked against each repository on 2026-12-23. Update the map when one of these changes.

- Infraflow deploys Nextcloud as its only application. No Host39 app is in its services yet.
- Infraflow installs the official Tailscale client. It does not use ZTNET, which builds on the same clients.
- ZTNET can set up the Headquarter agent, but the release it pins is empty until Headquarter publishes one.
- Wikilab holds a plan and a brand kit, and no guide.
