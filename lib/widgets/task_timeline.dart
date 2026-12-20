import 'package:material_ui/material_ui.dart';

import '../models/task.dart';
import '../screens/task_detail.dart';
import '../task_scope.dart';
import 'app_messages.dart';
import 'task_item.dart';

/// A scrollable timeline of [TaskItem]s shared by the Tasks and Completed tabs.
class TaskTimeline extends StatelessWidget {
  final List<Task> tasks;
  final bool highlightFirst;
  final Widget emptyState;

  const TaskTimeline({
    super.key,
    required this.tasks,
    required this.highlightFirst,
    required this.emptyState,
  });

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) return emptyState;

    final controller = TaskScope.of(context);

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      itemCount: tasks.length,
      itemBuilder: (context, index) {
        final task = tasks[index];
        return TaskItem(
          key: ValueKey(task.id),
          task: task,
          highlight: highlightFirst && index == 0,
          isFirst: index == 0,
          isLast: index == tasks.length - 1,
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => TaskDetailScreen(taskId: task.id),
            ),
          ),
          onToggle: () {
            controller.toggleTask(task.id);
            showSuccessSnackBar(
              context,
              task.isDone ? 'Task moved back to Tasks' : 'Task completed',
            );
          },
          onConfirmDelete: () => confirmDelete(context, task.title),
          onDelete: () {
            controller.deleteTask(task.id);
            showSuccessSnackBar(context, 'Task deleted');
          },
        );
      },
    );
  }
}
