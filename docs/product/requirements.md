# Requirements

## The product

The organization homepage is the public front door to host39. A visitor arriving with a goal should be able to find the relevant repo without knowing the project names. Someone considering installing a product should also be able to tell if it works on its own, depends on shared infrastructure, or merely integrates with another app.

## Reader journeys

- **Find a tool:** Start from a plain-language description of the use case, identify the right project, and reach its repository in one click. The homepage is an index and orientation guide, not a second copy of every installation manual.
- **Understand the suite:** Show relationships a newcomer would otherwise miss: shared auth and starter foundations, the distinct roles of Taskies, Milestones and Habits, and the connection between device management, private networking and Copilot. Distinguish required dependencies from optional integrations and avoid presenting placeholders as working releases.
- **See what is public:** Cover the host39 repos meant to be discoverable. Do not include personal/private projects in a public map just because they appeared in the same recording.

### Additional project details

- Update the `.github` repository’s profile README displayed on the host39 organization home page. Build on the current overview rather than assuming it is empty.
- List all public host39 repositories in the organization homepage/profile README except template repositories. Explain what each listed repo does, link directly to it, and describe relevant dependencies and integrations so readers can find what they want to install. Cover shared foundations, cross-app planning/task/habit links and home-lab management relationships without listing template repositories.
- Keep the overview useful on one page. Choose text, a map, a diagram, Mermaid, or a combination based on clarity; none is mandatory. Keep personal/private projects outside a public org inventory.
- Remove the “built in a: homelab” badge and the inaccurate AGPL license badge from the organization homepage. Do not add or replace them with any license badge.

## What to validate

A new reader can answer “Which app should I try?”, “What else do I need?” and “Where do I install it?” from one visit. Every public non-template host39 repository is listed with a useful description and a direct link; template repositories are excluded from the list. A diagram, table, grouping or short prose is fine if it makes the relationships easier to understand; none is mandated.
