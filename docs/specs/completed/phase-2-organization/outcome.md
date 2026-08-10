# Outcome: Phase 2 — Rich Task Organization

**Status:** Shipped.

## What shipped
- **Priorities:** optional High/Medium/Low on create/edit, visual badges, High
  visually prominent, filterable by priority.
- **Categories:** full category CRUD; assign/change/remove a task's category;
  deleting a category leaves its tasks uncategorized; category shown in list and
  filterable.
- **Sidebar filtering + sorting:** persistent left sidebar with multi-select
  filters (priority, category, completion status), active-filter indication,
  one-click clear; sort by creation date / due date / priority with
  session-persisted preference.

## Data model changes
- `Task` gained `priority` (enum: high/medium/low/null) and `category_id` (nullable FK).
- New `Category(name, timestamps)`.

## Divergences from the spec
- **Deferred:** collapsible sidebar on small screens (`[ ]` in the spec) — left
  for a future pass; not required for the desktop/tablet demo target.

## Notes
- Extended existing `TasksController` / `Task` model; added `CategoriesController`.
