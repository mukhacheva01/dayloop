import 'package:flutter/material.dart';

import '../../../shared/models/task_item.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({
    required this.tasks,
    required this.onCreateTask,
    required this.onToggleTask,
    super.key,
  });

  final List<TaskItem> tasks;
  final VoidCallback onCreateTask;
  final ValueChanged<TaskItem> onToggleTask;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pendingCount = tasks.where((task) => !task.isCompleted).length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 140),
        children: [
          Text(
            'Задачи',
            key: const Key('tasks-screen-title'),
            style: theme.textTheme.displayMedium,
          ),
          const SizedBox(height: 10),
          Text(
            'Разовые и постоянные дела, которые поддерживают твой день.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('На сегодня', style: theme.textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                        'Открыто $pendingCount задач. Сфокусируйся на следующем конкретном шаге.',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  key: const Key('create-task-button'),
                  onPressed: onCreateTask,
                  child: const Text('Добавить'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          SectionHeader(
            title: 'Список задач',
            actionLabel: '${tasks.length} элементов',
          ),
          const SizedBox(height: 16),
          ...tasks.map(
            (task) => TaskCard(
              task: task,
              onToggle: () => onToggleTask(task),
            ),
          ),
        ],
      ),
    );
  }
}
