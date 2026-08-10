# Project Documentation

This folder holds the planning and knowledge artifacts for the Todo app: goals,
working rules, and the feature specs / TDD plans produced during development.

## Layout

```
docs/
  goals/            # the "why" — vision, success criteria, milestone map
    discovery.md
  rules/            # project conventions and working agreements (add as they emerge)
  specs/
    .bee-state.md   # Bee workflow state (canonical location — see note below)
    in-progress/    # specs / TDD plans for work not yet shipped
    completed/      # specs / TDD plans for shipped work, grouped by phase
      phase-1-task-management/
      phase-2-organization/
      phase-3-calendar-view/
```

## Indexes

- [specs/README.md](specs/README.md) — how feature work is organized (live status
  lives in `specs/.bee-state.md`).
- [rules/README.md](rules/README.md) — index of the rules that govern the project.

Keep these indexes updated in the same commit that moves or adds a document.

## Conventions

- Each phase folder under `specs/completed/` (or `specs/in-progress/`) contains:
  - `spec.md` — the phase/feature spec.
  - `slice-*-tdd-plan.md` or `tdd-plan.md` — the TDD plan(s) for that work.
  - `outcome.md` (completed only) — what actually shipped and anything that
    diverged from the plan.
- When a phase ships, move its folder from `specs/in-progress/` to
  `specs/completed/` and add its `outcome.md` in the same commit.
- `goals/` describes intent and direction; `rules/` describes how we work.

## Note for the Bee workflow

Bee tooling reads its state from `docs/specs/.bee-state.md`, so that file stays at
this canonical path. The paths **inside** `.bee-state.md` point to the reorganized
locations above (e.g. `docs/goals/discovery.md`,
`docs/specs/completed/phase-3-calendar-view/spec.md`). When starting new work,
create the phase folder under `docs/specs/in-progress/` and record its paths in
`.bee-state.md`.
