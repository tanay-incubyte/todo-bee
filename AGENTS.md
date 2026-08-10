# Agent Guide

Short pointer so an AI session loads project context automatically. Start here.

## Read first
- **Docs index:** [docs/README.md](docs/README.md) — how documentation is organized.
- **Rules:** [docs/rules/](docs/rules/) — how we build (start at `conventions.md`).
- **Goals:** [docs/goals/discovery.md](docs/goals/discovery.md) — vision, success criteria, milestones.
- **Work status:** [docs/specs/.bee-state.md](docs/specs/.bee-state.md) — current phase/slice status ([specs/README.md](docs/specs/README.md) explains the layout).

## Working agreements
See [docs/rules/conventions.md](docs/rules/conventions.md) — the single source of
truth for stack, testing/TDD, git & branch protection, dependency management, and
security. (This repo is **public**; keep personal/private docs in the private repo below.)

## Private notes (local only)
- Personal/private material lives in a separate **private** repo:
  [todo-private](https://github.com/tanay-incubyte/todo-private) (link 404s without access).
- Locally it is bridged at `docs/private` — a **gitignored symlink** to
  `../../todo-private`. Read it there when working locally; it is never committed
  or exposed publicly.
- To set up the bridge on a new machine: clone `todo-private` next to this repo,
  then `ln -s ../../todo-private docs/private`.

## Bee workflow
Bee state lives at `docs/specs/.bee-state.md` (canonical path). Specs/plans live
under `docs/specs/completed/` and `docs/specs/in-progress/`.
