---
name: agentic
description: Start one pass through the spec-driven workflow and stop at the plan. Use when the user runs /agentic with a change, or asks to start an agentic run. A bugfix that leaves the current scenario unchanged does not use this skill.
---

# Agentic run

`/agentic` opens one pass through [agentic/workflow/spec-driven-design.md](../../../agentic/workflow/spec-driven-design.md). Section shapes live in [agentic/workflow/instructions.md](../../../agentic/workflow/instructions.md). Phase packs live in [agentic/context/context-lake.md](../../../agentic/context/context-lake.md). Load only the pack for the current phase. Product paths and review guidelines live in `AGENTS.md`.

The same command is the entry in Cursor and in Copilot CLI. Cursor loads it through `.cursor/skills/agentic/SKILL.md`.

A bugfix that leaves the current scenario unchanged does not use this command. Process-docs-only work that does not alter a scenario, endpoint, or contract also stays on the normal path in `AGENTS.md`.

The argument is the change, in the user's words. Example:

```text
/agentic <change in the user's words>
```

Follow the handoff rule in `agentic/workflow/instructions.md`.

## Plan

On the first invocation, run only the Plan phase.

1. Load the Plan pack in `agentic/context/context-lake.md`.
2. Write `agentic/context/plans/<slug>.plan.md` using the plan shape in `agentic/workflow/instructions.md`.
3. Stop. Do not write an issue. Do not edit a scenario or a specification. Do not edit application code.

Show the plan path and wait for the user to reply `approved`.

## Specify

When the user replies `approved` and the plan has no feature issue yet, follow `.github/skills/feature-specification/SKILL.md`. The plan is already approved; do not ask for another plan review.

Stop again. Do not edit application code.

## Build

A second `approved`, after the feature issue and the specification exist, allows the Build phase.

1. Load the Build pack in `agentic/context/context-lake.md`.
2. Set the feature status to `In-progress` in `agentic/context/specifications.md` and write the run in `agentic/run/active-context.md`.
3. Implement the smallest complete change that satisfies the approved requirements.
4. Stop for the ship review. Do not mark the feature `Done` in this step.

## Ship

When the user accepts the ship review:

1. Load the Ship pack in `agentic/context/context-lake.md`.
2. Follow that pack: status `Done`, remove the handoff, label specify-time snapshots, keep architecture matching the scenarios, and add a lesson only for a new pitfall.

## Invocation

```text
/agentic <change in the user's words>
```

Copilot CLI can reload project skills with `/skills reload`. Use `/skills info agentic` to confirm it is available.
