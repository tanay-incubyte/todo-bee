# Todo App

A single-user task management app built with **Ruby on Rails 8**, **Hotwire**, and
**Tailwind CSS**. It's a learning project — a hands-on way to explore modern Rails —
built with a spec-driven, test-first (TDD) workflow and polished enough to demo.

## Features

- **Tasks** — create, view, edit, complete/uncomplete, and delete tasks with title,
  optional description, and due date. Overdue and completed tasks are visually
  distinguished; delete asks for confirmation.
- **Priorities** — optional High / Medium / Low with visual badges and filtering.
- **Categories** — full CRUD; assign a task to a category and filter by it.
- **Sidebar filtering & sorting** — multi-select filters (status, priority, category),
  one-click clear, and sorting by creation date, due date, or priority
  (session-persisted).
- **Calendar view** — Month / Week / Day views of tasks by due date, with
  navigation, view switching, and the same filter bar.

## Tech stack

- **Ruby** 3.3.6, **Rails** ~> 8.0
- **Database** PostgreSQL
- **Frontend** Hotwire (Turbo + Stimulus), Import Maps, Propshaft, Tailwind CSS
- **Server** Puma (+ Thruster)
- **Background/infra** Solid Queue, Solid Cache, Solid Cable; Kamal for deploy
- **Testing** RSpec, FactoryBot, Shoulda Matchers, Capybara + Selenium (system specs)

## Getting started

### Prerequisites

- Ruby 3.3.6 (see `.ruby-version`)
- PostgreSQL running locally

`config/database.yml` connects as the `postgres` role on `localhost`. Adjust the
username/host there (or export `PGPASSWORD`) to match your local Postgres setup.

### Setup

```bash
bin/setup            # installs gems, prepares the database, and boots the app
```

Or step by step:

```bash
bundle install
bin/rails db:prepare
```

### Run

```bash
bin/dev              # starts the Rails server + Tailwind watch (Procfile.dev)
```

The app runs at http://localhost:3000.

## Testing

```bash
bundle exec rspec            # full suite
bundle exec rspec spec/models   # a subset
```

## Linting

```bash
bin/rubocop          # RuboCop (rails-omakase config)
```

## Continuous integration

GitHub Actions runs on every PR to `main`:

- **test** — the RSpec suite (required check for merging)
- **lint** — RuboCop
- **scan_js** — Importmap audit

`main` is protected: changes land via pull request with 1 approval and a green
`test` check.

## Project documentation

Planning and knowledge docs live in [`docs/`](docs/):

- [`docs/README.md`](docs/README.md) — documentation index
- [`docs/goals/discovery.md`](docs/goals/discovery.md) — vision, success criteria, milestones
- [`docs/rules/conventions.md`](docs/rules/conventions.md) — how we build (stack, testing, git, deps)
- [`docs/specs/`](docs/specs/) — feature specs, TDD plans, and shipped outcomes

## Status

Phases 1–3 shipped: core task management, rich organization (priorities,
categories, filtering), and the calendar view. See
[`docs/specs/README.md`](docs/specs/README.md) for details.
