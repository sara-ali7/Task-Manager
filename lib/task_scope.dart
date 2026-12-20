import 'package:material_ui/material_ui.dart';

import 'models/task.dart';

/// Holds the task list and all actions that modify it.
class TaskController extends ChangeNotifier {
  final List<Task> _tasks = [];
  int _nextId = 1;

  List<Task> get pendingTasks => _sortedTasks(isDone: false);
  List<Task> get completedTasks => _sortedTasks(isDone: true);

  Task? findById(String id) {
    for (final task in _tasks) {
      if (task.id == id) return task;
    }
    return null;
  }

  void addTask(String title, String description, TimeOfDay? time) {
    _tasks.add(
      Task(
        id: '${_nextId++}',
        title: title,
        description: description,
        time: time,
      ),
    );
    notifyListeners();
  }

  void updateTask(
    String id,
    String title,
    String description,
    TimeOfDay? time,
  ) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = Task(
      id: id,
      title: title,
      description: description,
      time: time,
      isDone: _tasks[index].isDone,
    );
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _tasks.indexWhere((t) => t.id == id);
    if (index == -1) return;
    _tasks[index] = _tasks[index].copyWith(isDone: !_tasks[index].isDone);
    notifyListeners();
  }

  void deleteTask(String id) {
    _tasks.removeWhere((t) => t.id == id);
    notifyListeners();
  }

  List<Task> _sortedTasks({required bool isDone}) {
    final list = _tasks.where((t) => t.isDone == isDone).toList();
    list.sort((a, b) => _minutes(a).compareTo(_minutes(b)));
    return list;
  }

  static int _minutes(Task t) =>
      t.time == null ? 24 * 60 + 1 : t.time!.hour * 60 + t.time!.minute;
}

/// Exposes [TaskController] to the widget tree and rebuilds listeners on change.
class TaskScope extends InheritedNotifier<TaskController> {
  const TaskScope({
    super.key,
    required TaskController controller,
    required super.child,
  }) : super(notifier: controller);

  static TaskController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<TaskScope>();
    assert(scope != null, 'No TaskScope found above this widget');
    return scope!.notifier!;
  }
}
