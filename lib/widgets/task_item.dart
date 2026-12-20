import 'package:material_ui/material_ui.dart';

import '../app_theme.dart';
import '../models/task.dart';

/// One task in the timeline: dot + line on the left and a card on the right.
/// Swipe left to delete (with confirmation).
class TaskItem extends StatelessWidget {
  final Task task;
  final bool highlight;
  final bool isFirst;
  final bool isLast;
  final VoidCallback onTap;
  final VoidCallback onToggle;
  final VoidCallback onDelete;
  final Future<bool> Function() onConfirmDelete;

  const TaskItem({
    super.key,
    required this.task,
    required this.highlight,
    required this.isFirst,
    required this.isLast,
    required this.onTap,
    required this.onToggle,
    required this.onDelete,
    required this.onConfirmDelete,
  });

  static const double _dotCenterY = 26;

  Widget _dot() {
    final BoxDecoration decoration;
    if (highlight) {
      decoration = BoxDecoration(
        color: AppColors.yellow,
        shape: BoxShape.circle,
        border: Border.all(
          color: AppColors.yellow.withValues(alpha: 0.4),
          width: 3,
        ),
      );
    } else if (task.isDone) {
      decoration = const BoxDecoration(
        color: AppColors.yellow,
        shape: BoxShape.circle,
      );
    } else {
      decoration = BoxDecoration(
        color: AppColors.background,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.yellow, width: 2),
      );
    }
    return Container(width: 14, height: 14, decoration: decoration);
  }

  Widget? _line() {
    if (isFirst && isLast) return null;
    const lineColor = ColoredBox(color: AppColors.yellow);
    if (isLast) {
      return const Positioned(
        left: 6,
        top: 0,
        height: _dotCenterY,
        width: 2,
        child: lineColor,
      );
    }
    return Positioned(
      left: 6,
      top: isFirst ? _dotCenterY : 0,
      bottom: 0,
      width: 2,
      child: lineColor,
    );
  }

  Widget _toggleButton() {
    final tooltip = task.isDone ? 'Mark as not completed' : 'Mark as completed';
    if (highlight) {
      return IconButton.filled(
        onPressed: onToggle,
        tooltip: tooltip,
        style: IconButton.styleFrom(
          backgroundColor: AppColors.ink,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        icon: const Icon(Icons.check),
      );
    }
    return IconButton(
      onPressed: onToggle,
      tooltip: tooltip,
      icon: Icon(
        task.isDone ? Icons.check_circle : Icons.radio_button_unchecked,
        color: task.isDone ? AppColors.yellow : AppColors.grey,
      ),
    );
  }

  Widget _card() {
    final time = task.time;
    final subColor =
        highlight ? AppColors.ink.withValues(alpha: 0.65) : AppColors.grey;

    return Material(
      color: highlight ? AppColors.yellow : Colors.transparent,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: task.isDone ? AppColors.grey : AppColors.ink,
                          decoration:
                              task.isDone ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    if (time != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        formatTime(time),
                        style: TextStyle(fontSize: 12, color: subColor),
                      ),
                    ],
                  ],
                ),
              ),
              if (task.description.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 4, right: 8),
                  child: Text(
                    task.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.3,
                      color: subColor,
                    ),
                  ),
                ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  IconButton(
                    tooltip: 'Delete task',
                    onPressed: () async {
                      if (await onConfirmDelete()) onDelete();
                    },
                    icon: Icon(Icons.delete_outline, color: subColor),
                  ),
                  _toggleButton(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final line = _line();

    return Stack(
      children: [
        ?line,
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 28,
              height: 52,
              child: Stack(
                children: [
                  Positioned(left: 0, top: _dotCenterY - 7, child: _dot()),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Dismissible(
                  key: ValueKey('dismiss_${task.id}'),
                  direction: DismissDirection.endToStart,
                  confirmDismiss: (_) => onConfirmDelete(),
                  onDismissed: (_) => onDelete(),
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.error,
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: _card(),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
