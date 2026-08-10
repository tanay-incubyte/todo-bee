# Work Status

Authoritative status of feature work. Each phase/feature is one folder with a
`spec.md`, its TDD plan(s), and — once shipped — an `outcome.md` recording what
actually shipped and anything that diverged from the plan.

When a phase ships, move its folder from `in-progress/` to `completed/` and add
its `outcome.md` in the same commit.

## Completed

| Phase | Folder | Summary |
|-------|--------|---------|
| Phase 1 | [completed/phase-1-task-management](completed/phase-1-task-management/) | Core task CRUD, completion toggle, polished UI |
| Phase 2 | [completed/phase-2-organization](completed/phase-2-organization/) | Priorities, categories, sidebar multi-select filtering + sorting |
| Phase 3 | [completed/phase-3-calendar-view](completed/phase-3-calendar-view/) | Month/Week/Day calendar with filtering |

## In progress

_None right now._ New work starts in `in-progress/<phase-or-feature>/`.

## Workflow state

`.bee-state.md` (in this folder) holds Bee workflow state and points to the
current spec/plan paths. It stays at this canonical path so Bee tooling finds it.
