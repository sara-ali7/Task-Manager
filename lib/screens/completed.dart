import 'package:material_ui/material_ui.dart';

import '../task_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_timeline.dart';

/// Tab 2: tasks marked as complete.
class CompletedScreen extends StatelessWidget {
  const CompletedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final completed = TaskScope.of(context).completedTasks;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${completed.length} done',
                  style: const TextStyle(color: Colors.black54),
                ),
                const Text(
                  'Completed',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
          Expanded(
            child: TaskTimeline(
              tasks: completed,
              highlightFirst: false,
              emptyState: const EmptyState(
                icon: Icons.task_alt,
                title: 'Nothing completed yet',
                message: 'Finished tasks will show up here.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
