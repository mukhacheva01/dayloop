import 'package:flutter/material.dart';

import '../../../shared/models/task_item.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    required this.task,
    required this.onToggle,
    super.key,
  });

  final TaskItem task;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(26),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: task.accentColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(task.title, style: theme.textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(
                  '${task.timeLabel} • ${task.priorityLabel} приоритет',
                  style: theme.textTheme.bodyMedium,
                ),
                const SizedBox(height: 8),
                Text(task.note, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _TaskTag(
                      label: task.isRecurring ? 'Повторяющаяся' : 'Разовая',
                    ),
                    _TaskTag(
                      label: task.isCompleted ? 'Выполнено' : 'Запланировано',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            onPressed: onToggle,
            style: IconButton.styleFrom(
              backgroundColor: task.isCompleted
                  ? task.accentColor.withValues(alpha: 0.2)
                  : scheme.surfaceContainerHighest,
            ),
            icon: Icon(
              task.isCompleted ? Icons.check_rounded : Icons.schedule_rounded,
              color: task.isCompleted ? task.accentColor : scheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskTag extends StatelessWidget {
  const _TaskTag({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(label),
    );
  }
}
