import 'package:material_ui/material_ui.dart';

import '../task_scope.dart';
import '../widgets/task_form.dart';

class AddTaskScreen extends StatelessWidget {
  const AddTaskScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TaskScope.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Add task')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: TaskForm(
            submitLabel: 'Add task',
            successMessage: 'Task added',
            onSubmit: controller.addTask,
          ),
        ),
      ),
    );
  }
}
