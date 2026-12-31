# Todo App Implementation Plan

## Goal

Replace the existing rainwater calculator template with a polished, offline-first Flutter todo app. Users can organize everyday tasks, set due dates and priorities, mark work complete, and retain their list on the device.

## Screens and navigation

- **Today** — date-aware overview of due and upcoming tasks, with a quick-add action.
- **All tasks** — the full task list with search and status/priority filters.
- **Completed** — completed tasks, with the option to restore or remove them.
- **Task editor** — create and edit a task's title, notes, due date, and priority.
- **Preferences** — light, dark, or system appearance selection.
- **Bottom navigation:** Today, All tasks, Completed. The task editor opens from the add action; preferences open from the app-bar menu.

## Data and persistence

- A task contains an ID, title, optional notes, optional due date, priority, completion state, and creation timestamp.
- Store the task collection as JSON in the existing `shared_preferences` dependency. Load it at startup and persist every mutation, so the app remains usable offline after restart.
- Use a small typed model and repository/provider boundary; no account, network service, or sync is in scope.

## Theme and file structure

- Use Flutter Material 3 with coordinated light and dark color schemes and a persisted system/light/dark preference.
- Keep the existing `lib/` layout and add focused files:

```text
lib/
  app.dart
  main.dart
  models/
    todo_task.dart
  providers/
    todo_provider.dart
  screens/
    today_screen.dart
    tasks_screen.dart
    completed_screen.dart
    task_editor_screen.dart
  services/
    todo_repository.dart
  theme/
    app_theme.dart
  widgets/
    task_tile.dart
```

The existing rainwater app shell and screens will be retired or replaced as the todo flow is connected. Existing files will not be overwritten until the user approves the plan and the specific file changes.

## Milestones

| Milestone | Deliverable | Screenshot | Verification |
|---|---|---|---|
| M1 | Todo app shell, Material 3 light/dark themes, and Today/All/Completed navigation | `assets/screenshots/02-todo-shell.png` | `flutter analyze`, `flutter test` |
| M2 | Typed task model, local repository, provider state, and persistence tests | `assets/screenshots/03-local-tasks.png` | `flutter analyze`, `flutter test` |
| M3 | Task creation/editing with title validation, notes, due date, and priority | `assets/screenshots/04-task-editor.png` | `flutter analyze`, `flutter test` |
| M4 | Completion, restore/delete actions, and Today/All/Completed task views | `assets/screenshots/05-task-workflow.png` | `flutter analyze`, `flutter test` |
| M5 | Search, useful filters, empty states, and persisted appearance preferences | `assets/screenshots/06-search-preferences.png` | `flutter analyze`, `flutter test` |
| M6 | Responsive/accessibility polish, regression coverage, and final app verification | `assets/screenshots/07-finished-app.png` | `flutter analyze`, `flutter test` |

Each screenshot is to be captured from the running app only after that milestone works. The existing `assets/screenshots/01-app-shell.png` will not be overwritten or represented as a todo-app screenshot.

## Risks and open questions

- SharedPreferences is appropriate for a small, single-device list, but is not a database or a cross-device sync mechanism.
- Due dates will be stored as date values and displayed in the device's local time zone; timezone changes should not shift a task to another calendar day.
- The project currently contains rainwater-specific UI and package metadata. The user must approve the plan before any app files are changed; existing files will not be overwritten without approval.
- No extra dependencies are planned; verify the existing dependency set and analyzer before implementation.
- No cloud sync, sign-in, notifications, or collaboration are included in this first version.
