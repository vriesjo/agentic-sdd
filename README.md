# agentic-sdd

Spec-driven agent workflow as a file convention: phase packs, stop gates, and overlay-sync into product repos. Not a runtime.

This is **context engineering**, not a long `/agentic` prompt.

Durable facts stay in the **product** repo: architecture, scenarios, specifications, issues. This repo supplies the **loop**: which files a phase may read, what it must write, and when it must stop.

Product `AGENTS.md` stays short and always-on. It points at `agentic/workflow/instructions.md`. `/agentic` loads one phase pack from the context lake, writes that pack back, and waits for approval before code.

Existing projects do not import this as a library. They overlay tagged generic paths. Product context files are never overwritten.

**Not:** an MCP server, an LLM wrapper, or a replacement for `architecture.md`.

## Layout

| Path | Overlay | Role |
| --- | --- | --- |
| `agentic/workflow/instructions.md` | replace | Section shapes and handoff rule |
| `agentic/workflow/spec-driven-design.md` | replace | Loop diagram |
| `agentic/context/context-lake.md` | replace | Entities and phase packs |
| `.github/skills/` | replace | `/agentic` and `/feature-specification` procedures |
| `.cursor/skills/` | replace | Thin pointers at the GitHub skills |
| `.cursor/rules/spec-driven-design.mdc` | replace | Always-on gate pointer |
| `.cursor/rules/copilot-memory.mdc` | replace | Always-on pointer; no shapes |
| `AGENTS.md` | install if missing | Short product entry; must keep the instructions pointer |
| `agentic/context/architecture.md` and other lake files | install if missing | Product fills these |

## New product repo

Copy this tree, or use it as a GitHub template. Edit `AGENTS.md`: product name, application-code trees, verification, review guidelines. Fill `architecture.md` and `scenarios.md` from the implemented system.

## Existing product repo

Pin a tag, then overlay:

```sh
./sync.sh /path/to/product
```

Dry-run / CI:

```sh
./sync.sh --check /path/to/product
```

`--check` fails when a replace-listed file drifted, or when `AGENTS.md` exists and does not point at `agentic/workflow/instructions.md`.

Replace list: [`overlay.allowlist`](overlay.allowlist).  
Install-if-missing: [`overlay.install-if-missing`](overlay.install-if-missing).

Never overwritten once present: architecture, scenarios, specifications, plans, issues, active-context, lessons, and `AGENTS.md`.

## `/agentic`

```text
/agentic <change in the user's words>
```

1. **Plan** — write `agentic/context/plans/<slug>.plan.md`, stop.
2. User replies `approved`.
3. **Specify** — issue, scenario, specification; stop. No application code.
4. Second `approved`.
5. **Build** — smallest change; status `In-progress`; write the handoff; stop for ship.
6. **Ship** — `Done`; clear the handoff.

A bugfix that does not change a scenario stays on the product `AGENTS.md` path and does not use `/agentic`.
