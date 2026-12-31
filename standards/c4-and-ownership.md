# C4 diagrams and ownership

The full rules are in `.agents/skills/c4-figjam-diagrams/SKILL.md`. Summary:

- C4 model. L1 System Context and L2 Containers by default. L3 for each main flow when asked.
- One FigJam section per level, each with a legend.
- Colors: people violet, system in scope / Webflow blue, middleware green, edge orange, source systems yellow, CRM pink, third-party teal, legacy gray.
- Lines: thick = call through middleware, dotted = event, webhook or queue, thin = page request or user action.
- Each section title starts with its owner: `<Owner> · <name>`. Each legend has an owner row.
- Keep the Mermaid source in `docs/c4/*.mmd`. If the board is edited by hand, the board wins.
