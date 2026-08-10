# Specs

Feature work, organized as one folder per phase/feature. Each folder holds a
`spec.md`, its TDD plan(s), and — once shipped — an `outcome.md` (what actually
shipped and anything that diverged from the plan).

- `completed/` — shipped work
- `in-progress/` — active work; move a folder here to `completed/` when it ships,
  adding its `outcome.md` in the same commit

## Live status

`.bee-state.md` (in this folder) is the source of truth for current phase/slice
status and the paths of the active spec and plan. Check it rather than duplicating
status here.
