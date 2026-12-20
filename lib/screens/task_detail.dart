import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../models/task.dart';
import '../task_scope.dart';
import '../widgets/app_messages.dart';
import '../widgets/empty_state.dart';
import 'edit_task.dart';

/// Detail view for the task matching [taskId].
class TaskDetailScreen extends StatelessWidget {
  final String taskId;

  const TaskDetailScreen({super.key, required this.taskId});

  Future<void> _delete(
    BuildContext context,
    TaskController controller,
    Task task,
  ) async {
    final confirmed = await confirmDelete(context, task.title);
    if (!confirmed || !context.mounted) return;

    showSuccessSnackBar(context, 'Task deleted');
    Navigator.of(context).pop();
    controller.deleteTask(task.id);
  }

  @override
  Widget build(BuildContext context) {
    final controller = TaskScope.of(context);
    final task = controller.findById(taskId);

    if (task == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Task details')),
        body: const EmptyState.taskNotFound(),
      );
    }

    final time = task.time;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Task details'),
        actions: [
          IconButton(
            tooltip: 'Edit task',
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => EditTaskScreen(taskId: task.id),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: task.isDone ? Colors.white : AppColors.yellow,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      decoration:
                          task.isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        task.isDone
                            ? Icons.check_circle
                            : Icons.pending_outlined,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(task.isDone ? 'Completed' : 'Pending'),
                      if (time != null) ...[
                        const SizedBox(width: 16),
                        const Icon(Icons.access_time, size: 18),
                        const SizedBox(width: 6),
                        Text(formatTime(time)),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    task.description.isEmpty
                        ? 'No description added.'
                        : task.description,
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () {
                controller.toggleTask(task.id);
                showSuccessSnackBar(
                  context,
                  task.isDone ? 'Task moved back to Tasks' : 'Task completed',
                );
              },
              icon: Icon(task.isDone ? Icons.undo : Icons.check),
              label: Text(
                task.isDone ? 'Mark as not completed' : 'Mark as completed',
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => _delete(context, controller, task),
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete task'),
            ),
          ],
        ),
      ),
    );
  }
}
