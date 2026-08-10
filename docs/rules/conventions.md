# Project Conventions

Working agreements for this project. These are living rules — update them as the
project evolves. They capture decisions already made so they don't get relitigated.

## Tech stack

- **Framework:** Ruby on Rails 8 (use modern conventions, not legacy patterns).
- **Frontend:** Hotwire (Turbo + Stimulus) + import maps. No heavy JS framework.
- **CSS:** Tailwind CSS (Rails 8 native support).
- **Database:** PostgreSQL.
- **Architecture:** Standard Rails MVC. Keep controllers thin, models focused.

## Testing

- **Framework:** RSpec (`rspec-rails`), with `factory_bot_rails` and
  `shoulda-matchers`.
- **Approach:** TDD — write a failing test first, make it pass, then refactor.
- Prefer behavior-focused tests. Use factories, not fixtures, for test data.
- Keep the `test` suite green — it is the required CI check for merging.

## Workflow (spec-driven / Bee)

- Plan work as specs + TDD plans under `docs/specs/` (see `docs/README.md`).
- New work starts in `docs/specs/in-progress/<phase-or-feature>/`; move the folder
  to `docs/specs/completed/` once shipped.
- Record goals/intent in `docs/goals/`; record how-we-work rules here in `docs/rules/`.

## Git & branching

- `main` is protected: PRs only, **1 approval required**, `test` check must pass.
  No self-approval; no direct pushes.
- Branch names: `feat/…`, `fix/…`, `chore/…`, `docs/…`, `test/…`.
- Merge into `main` with a **merge commit** by default; squash is available when
  collapsing a noisy branch. (Linear history is not enforced.)
- Write clear commit messages: what changed and why.

## Dependencies

- Managed **manually** — no Dependabot auto-PRs. Update on demand:
  - `bundle outdated` to see what's behind.
  - `bundle update <gem>` for a specific gem.
  - `bundle audit check --update` (bundler-audit) to check for known CVEs.

## Security

- Never commit secrets (credentials, `master.key`, `.env`). Keep them out of the repo.
- This is a **public** repo — keep personal/career docs (profile, skill gaps) out of it.
