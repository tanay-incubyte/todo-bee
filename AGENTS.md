# Agent Guide

Short pointer so an AI session loads project context automatically. Start here.

## Read first
- **Docs index:** [docs/README.md](docs/README.md) — how documentation is organized.
- **Rules:** [docs/rules/](docs/rules/) — how we build (start at `conventions.md`).
- **Goals:** [docs/goals/discovery.md](docs/goals/discovery.md) — vision, success criteria, milestones.
- **Work status:** [docs/specs/README.md](docs/specs/README.md) — what's shipped and what's next.

## Working agreements (summary — see docs/rules/conventions.md for detail)
- Rails 8 + Hotwire + Tailwind + PostgreSQL, standard MVC.
- Tests: RSpec + factory_bot + shoulda-matchers, TDD. Keep the `test` suite green.
- `main` is protected: PRs only, 1 approval required, `test` check must pass, no
  self-approval or direct pushes.
- Dependencies are managed manually (`bundle update` / `bundle audit`) — no Dependabot.
- Never commit secrets. This repo is **public**; keep personal/private docs in the
  separate private repo, not here.

## Bee workflow
Bee state lives at `docs/specs/.bee-state.md` (canonical path). Specs/plans live
under `docs/specs/completed/` and `docs/specs/in-progress/`.
