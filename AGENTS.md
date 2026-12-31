# AGENTS.md

Product instructions for **this product**. They apply to interactive sessions and assigned issues. Rename the heading in this paragraph to the product name. Overlay never replaces this file once it exists.

For a change to supported behavior (a scenario, an endpoint, a forwarded route, or a contract), follow [`agentic/workflow/instructions.md`](agentic/workflow/instructions.md). `/agentic` stop gates are [`.github/skills/agentic/SKILL.md`](.github/skills/agentic/SKILL.md). A bugfix that keeps the current scenario does not use that path.

## Application code

Name the trees an agent may change. Documentation for the plan and the feature is allowed before approval.

## Product memory

Load these in the phase pack from [`context-lake.md`](agentic/context/context-lake.md). Do not assume them from this file.

- [`architecture.md`](agentic/context/architecture.md)
- [`scenarios.md`](agentic/context/scenarios.md)
- [`specifications.md`](agentic/context/specifications.md)
- [`active-context.md`](agentic/run/active-context.md)
- [`agentic/run/issues/`](agentic/run/issues/)
- [`lessons-learned.md`](agentic/context/lessons-learned.md)

Prefer existing architecture, naming, ports, adapters, services, and test patterns. Keep documentation synchronized with implemented behavior.

## Verification

- **Documentation-only:** links, headings, anchors, synchronized FR IDs, and `git diff --check`.
- **Code, architecture, or database:** name the product commands here.

## Code review

Name the product review guidelines, if any.
