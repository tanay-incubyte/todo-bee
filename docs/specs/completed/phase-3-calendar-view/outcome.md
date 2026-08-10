# Outcome: Phase 3 — Calendar View

**Status:** Shipped.

## What shipped
- **Month / Week / Day views** of tasks by due date, with previous/next
  navigation and a header showing the current range; current day highlighted.
- **View switching** (Month/Week/Day) with the selected view persisted while
  navigating dates.
- **Task display** on day cells: title (truncated), priority badge, completion
  strikethrough; clicking a task opens its detail page. Tasks without due dates
  are intentionally excluded from the calendar.
- **Filtering (added beyond the original read-only scope):** same filter bar as
  the task list (status, priority, category), multi-select, persisted across
  date navigation and view switches.

## Divergences from the spec
- **Added scope:** filtering was not in the initial "read-only view" framing but
  was implemented for consistency with the task list.

## Notes
- New `CalendarController`; reuses the existing `Task` model and `due_date`.
- At completion the Minitest suite reported **75 tests / 162 assertions** for the
  calendar work. The whole suite was later migrated to **RSpec** (see repo
  history), so current counts differ.
