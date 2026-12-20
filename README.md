# Task Manager App

## About

Task Manager App is a Flutter application for creating, viewing, editing, completing, and deleting tasks. It organizes pending work in a Today timeline and moves finished items into a separate Completed view. The app uses local in-memory state, Material 3 styling, validation, and reusable widgets to provide a simple and responsive task-management experience.

## Screenshots | Add

| ![Task list screen](lib/screenshots/task-list.png) | ![Add task form](lib/screenshots/add-task.png) | ![Completed task list](lib/screenshots/completed-task.png) |

> Add `task-list.png` and `add-task-form.png` to `lib/screenshots/` to display the two screenshots above.

## Widgets and Concepts Used

- `MaterialApp`, `Scaffold`, `SafeArea`, `AppBar`, and `NavigationBar`
- `IndexedStack`, `ListView`, `Row`, `Column`, `Stack`, `Positioned`, and `Padding`
- `FilledButton`, `OutlinedButton`, `IconButton`, `TextFormField`, and `InputDecorator`
- `InheritedNotifier` with `ChangeNotifier` for shared task state
- `TaskScope` for accessing the controller throughout the widget tree
- Stateful and stateless widgets
- Navigation with `Navigator` and `MaterialPageRoute`
- Form validation and `TimeOfDay` selection
- `Dismissible` swipe-to-delete actions and delete confirmation dialogs
- Reusable widgets, including `TaskForm`, `TaskItem`, `TaskTimeline`, and `EmptyState`
- Conditional UI, list sorting, filtering, and completion status management
- Material 3 theming with custom colors and input/button styles
