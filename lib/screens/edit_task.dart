import 'package:material_ui/material_ui.dart';

import '../task_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_form.dart';

/// Edit screen for the task matching [taskId], reusing [TaskForm].
class EditTaskScreen extends StatelessWidget {
  final String taskId;

  const EditTaskScreen({super.key, required this.taskId});

  @override
  Widget build(BuildContext context) {
    final controller = TaskScope.of(context);
    final task = controller.findById(taskId);

    return Scaffold(
      appBar: AppBar(title: const Text('Edit task')),
      body: task == null
          ? const EmptyState.taskNotFound()
          : SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: TaskForm(
                  initialTask: task,
                  submitLabel: 'Save changes',
                  successMessage: 'Task updated',
                  onSubmit: (title, description, time) =>
                      controller.updateTask(task.id, title, description, time),
                ),
              ),
            ),
    );
  }
}
