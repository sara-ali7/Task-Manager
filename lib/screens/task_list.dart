import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../task_scope.dart';
import '../widgets/empty_state.dart';
import '../widgets/task_timeline.dart';
import 'add_task.dart';

/// Tab 1: today's pending tasks.
class TaskListScreen extends StatelessWidget {
  const TaskListScreen({super.key});

  String _todayText() {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December',
    ];
    final now = DateTime.now();
    return '${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  @override
  Widget build(BuildContext context) {
    final pending = TaskScope.of(context).pendingTasks;

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _todayText(),
                        style: const TextStyle(color: Colors.black54),
                      ),
                      const Text(
                        'Today',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const AddTaskScreen()),
                  ),
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Add task'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: _WeekStrip(),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TaskTimeline(
              tasks: pending,
              highlightFirst: true,
              emptyState: const EmptyState(
                icon: Icons.event_available,
                title: 'No tasks yet',
                message: 'Tap “Add task” to create your first one.',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Mon-Sun row for the current week. Today is highlighted in yellow.
class _WeekStrip extends StatelessWidget {
  const _WeekStrip();

  static const _names = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));

    return Row(
      children: List.generate(7, (i) {
        final day = monday.add(Duration(days: i));
        final isToday =
            day.year == now.year && day.month == now.month && day.day == now.day;

        return Expanded(
          child: Column(
            children: [
              Text(
                _names[i],
                style: TextStyle(
                  color: isToday ? AppColors.yellow : AppColors.grey,
                  fontWeight: isToday ? FontWeight.w700 : FontWeight.normal,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${day.day}',
                style: TextStyle(
                  color: isToday ? AppColors.yellow : AppColors.ink,
                  fontWeight: isToday ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                width: 4,
                height: 4,
                decoration: BoxDecoration(
                  color: isToday ? AppColors.yellow : Colors.transparent,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
