# Spec-driven instructions

Generic Spec-Driven Development contract. Product `AGENTS.md` must point at this file. Overlay from `agentic-sdd` replaces this file. Do not put product architecture, review guideline paths, or application-code trees here.

The loop is [spec-driven-design.md](spec-driven-design.md). Phase packs are [context-lake.md](../context/context-lake.md). `/agentic` stop gates are `.github/skills/agentic/SKILL.md`.

Start this lifecycle for a change to supported behavior: a scenario, an endpoint, a forwarded route, or a contract. A bugfix that keeps the current scenario does not. Process-docs-only work that does not alter those also stays on the product `AGENTS.md` path.

`active-context.md` lists only `In-progress` features. Specify does not write it. Build writes it when status becomes `In-progress`. Ship removes it when `Done`. Draft stays in `specifications.md`.

## Repository memory (convention)

| File | Purpose |
| --- | --- |
| [spec-driven-design.md](spec-driven-design.md) | Spec-Driven-Development process. |
| [context-lake.md](../context/context-lake.md) | Context each phase reads and writes. |
| `agentic/context/architecture.md` | System map. Product fills this. |
| `agentic/context/scenarios.md` | Supported flows. Product fills this. |
| `agentic/context/specifications.md` | Feature specifications. Product fills this. |
| `agentic/run/active-context.md` | In-progress handoff. |
| `agentic/run/issues/` | Feature issues (specify-time working documents). |
| `agentic/context/lessons-learned.md` | Reusable process lessons. |
| `agentic/context/plans/` | Approved and draft plans. |

`agentic/context/` holds architecture, scenarios, specifications, lessons, and the context lake. `agentic/run/` holds the handoff and the feature issues.

Load architecture, scenarios, and issues only as the current phase pack requires. Do not assume them from this file.

## Operating rules

1. Inspect the repository and the phase pack before making assumptions.
2. Preserve unrelated worktree changes. Check `git status` before editing.
3. Keep documentation synchronized with implemented behavior. Do not document unsupported endpoints, automatic processes, or guarantees that the code does not provide.
4. Use subagents only when separate context is genuinely useful. Give each delegated task a bounded objective.

## 1 Plan shape

A plan in `agentic/context/plans/` contains:

- current behavior, target behavior, bounded context, steps, verification, risks.

Ask when status, priority, scope, compatibility, or behavior is materially ambiguous.

## 2 Feature issue shape

The feature issue in `agentic/run/issues/` contains at least:

- Feature title, status, priority, context, and bounded context.
- A link to the specification FR table (`FR-01`, `FR-02`, ...); quote IDs for implementation notes rather than cloning the table as live truth.
- Non-functional requirements, or an explicit `Not yet` when none are defined.
- Application contract (e.g. rest, broker) for the feature, if applicable.
- A sequenced high-level implementation plan.
- A link to the Gherkin scenarios.
- Acceptance criteria.
- Technical analysis labeled **Specify-time snapshot**. After Build, as-built code is `agentic/context/architecture.md`.

## 3 Scenario shape

Read the scenario structure in `agentic/context/scenarios.md` before editing it.

Add a scenario when the feature introduces a new user or operational flow. Update an existing scenario when the feature changes a supported flow. Preserve the template:

1. Gherkin `Given` / `When` / `Then` description;
2. high-level technical analysis;
3. acceptance criteria.

The scenario must describe observable behavior and supported interfaces. Include REST endpoints, MCP tools, jobs, events, or operational triggers only when they exist or are explicitly part of the approved feature scope. Use a stable heading such as `Scenario N: <name>` and keep scenario numbering unique.

## 4 Specification shape

Read the established structure in `agentic/context/specifications.md` before editing it.

Add or update a feature entry containing:

- `## Feature: <clear title>`;
- `Status`;
- `Priority` when known;
- `Parent Specs`, normally linking to `architecture.md` and any relevant specification baseline;
- `Bounded Context`;
- a concise overview;
- functional requirements with stable `FR-01`, `FR-02`, ... IDs;
- non-functional requirements, or an explicit `Not yet` when none are defined;
- a sequenced high-level implementation plan;
- a `Resources` section linking to the relevant scenario anchor and feature issue document when those files exist.

The scenario link is mandatory for behavior-driven features. Use a repository-relative link, for example:

```markdown
- [Scenario N: <name>](./scenarios.md#scenario-n-<name>)
```

The issue **links** the specification FR table. Do not treat a cloned FR table in the issue as live truth. Keep feature terminology, FR IDs, status, and priority synchronized.

## 5 Handoff

`active-context.md` lists only `In-progress` features. Specify does not write it. Build writes it when status becomes `In-progress`. Ship removes it when `Done`. Draft stays in `specifications.md`.

Do not claim implementation has started when only documentation was prepared. Do not copy stale feature history into a new feature entry. Finished features stay in `agentic/context/specifications.md`.

## 6 Implement only after scope is ready

Before changing application code (named in the product `AGENTS.md`):

1. Re-read the linked scenario, specification, issue document, architecture, and active context.
2. Confirm the requested status and priority are appropriate.
3. Update the feature status to `In-progress` in `agentic/context/specifications.md`.
4. Update `active-context.md` to identify the implementation focus.
5. Implement the smallest complete change that satisfies the requirements.

If implementation changes the supported behavior, update the scenario, specification, issue document, architecture, and README as applicable rather than leaving documentation behind the code.

## Verification

- **Documentation-only changes:** check links, headings, anchors, synchronized FR IDs, and `git diff --check`; application tests are not required.
- **Code, architecture, or database changes:** use the verification named in the product `AGENTS.md`.

Before completion, review the diff for accidental scope expansion, stale references, unsupported behavior, missing acceptance criteria, and broken documentation links. Record a concise reusable lesson in `agentic/context/lessons-learned.md` only when the work reveals a genuinely new process pitfall; do not add entries for routine changes.
