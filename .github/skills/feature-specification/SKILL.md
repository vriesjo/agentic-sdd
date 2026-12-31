---
name: feature-specification
description: Prepare a repository feature specification after a plan is approved. Update agentic/context/specifications.md, agentic/context/scenarios.md, and the feature issue. Use when an agentic plan is approved, or when the user runs /feature-specification.
---

# Feature Specification Workflow

Use this skill to prepare feature-planning documents in this repository. The output is a specification for future implementation, not the implementation itself.

Follow the file map and section shapes in `agentic/workflow/instructions.md`. Load the Define feature pack in `agentic/context/context-lake.md`. Read `AGENTS.md` for product application-code paths and review guidelines. Do not copy paths from older issue files.

Do not modify application code, create a remote GitHub issue, or begin implementation as part of this workflow unless the user separately asks for it.

## Workflow

1. Read `agentic/workflow/instructions.md`, `AGENTS.md`, and `agentic/context/lessons-learned.md`. Inspect the architecture, the matching specification and scenario sections, and `git status`. Preserve unrelated worktree changes.
2. Ask focused questions for missing decisions that materially affect scope, behavior, compatibility, status, or priority. If no status is provided, propose `Draft`; ask the user to choose a priority rather than inventing one.
3. When `/agentic` already recorded plan approval in this conversation, continue without a second plan review. Otherwise present the analysis and wait for approval before editing specification files.
4. Write the specification, scenario, and issue using the shapes in `agentic/workflow/instructions.md`. The issue links the specification FR table and labels technical analysis **Specify-time snapshot**. Do not clone the FR table as live truth. Do not write the handoff.

Follow the handoff rule in `agentic/workflow/instructions.md`.

## Verification

- Confirm FR IDs, status, priority, and plan in the specification. Confirm links resolve.
- Run a whitespace and diff check. Do not run application tests for documentation-only changes.
- Report the specification path and issue-file path. State clearly that this workflow prepared specifications only.

## Invocation

`/agentic` calls this procedure after the plan is approved. Cursor uses this same procedure through `.cursor/skills/feature-specification/SKILL.md`.

In GitHub Copilot CLI, invoke this skill with the feature idea, for example:

```text
/feature-specification <feature in the user's words>
```

If starting with no detailed description, invoke `/feature-specification` and provide the feature idea when prompted. Copilot CLI can reload project skills with `/skills reload`; use `/skills info feature-specification` to confirm it is available.
