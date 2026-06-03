import 'package:flutter/material.dart';

import '../../../shared/models/habit_preview.dart';
import '../../../shared/models/task_item.dart';
import '../../../shared/widgets/section_header.dart';
import '../../tasks/widgets/task_card.dart';
import '../widgets/daily_focus_card.dart';
import '../widgets/habit_card.dart';
import '../widgets/progress_overview_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.habits,
    required this.tasks,
    required this.onCreateHabit,
    required this.onOpenHabit,
    required this.onToggleHabit,
    required this.onCreateTask,
    required this.onToggleTask,
    super.key,
  });

  final List<HabitPreview> habits;
  final List<TaskItem> tasks;
  final VoidCallback onCreateHabit;
  final ValueChanged<HabitPreview> onOpenHabit;
  final ValueChanged<HabitPreview> onToggleHabit;
  final VoidCallback onCreateTask;
  final ValueChanged<TaskItem> onToggleTask;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final highlightedTasks = tasks.take(2).toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 140),
        children: [
          Text(
            'Сегодня',
            key: const Key('today-screen-title'),
            style: theme.textTheme.displayMedium,
          ),
          const SizedBox(height: 8),
          Text(
            '2 июня • мягкий фокус на важные ритуалы, задачи и спокойный ритм дня',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          const DailyFocusCard(),
          const SizedBox(height: 16),
          const ProgressOverviewCard(),
          const SizedBox(height: 28),
          SectionHeader(
            key: const Key('today-habits-section'),
            title: 'Привычки дня',
            actionLabel: '${habits.length} активны',
          ),
          const SizedBox(height: 16),
          ...habits.map(
            (habit) => HabitCard(
              habit,
              onTap: () => onOpenHabit(habit),
              onToggle: () => onToggleHabit(habit),
            ),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Ближайшие задачи',
            actionLabel: '${tasks.length} сегодня',
          ),
          const SizedBox(height: 16),
          ...highlightedTasks.map(
            (task) => TaskCard(
              task: task,
              onToggle: () => onToggleTask(task),
            ),
          ),
          const SizedBox(height: 24),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _QuickActionCard(
                    cardKey: const Key('create-habit-card-title'),
                    buttonKey: const Key('create-habit-button'),
                    title: 'Новая привычка',
                    body: 'Добавь регулярный ритуал, который легко повторять.',
                    buttonLabel: 'Создать',
                    onPressed: onCreateHabit,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _QuickActionCard(
                    cardKey: const Key('create-task-card-title'),
                    buttonKey: const Key('create-task-quick-button'),
                    title: 'Новая задача',
                    body: 'Запланируй разовое или повторяющееся дело на день.',
                    buttonLabel: 'Добавить',
                    onPressed: onCreateTask,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.cardKey,
    required this.buttonKey,
    required this.title,
    required this.body,
    required this.buttonLabel,
    required this.onPressed,
  });

  final Key cardKey;
  final Key buttonKey;
  final String title;
  final String body;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: scheme.primary,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                key: cardKey,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: scheme.onPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                body,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.82),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ElevatedButton(
            key: buttonKey,
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.onPrimary,
              foregroundColor: scheme.primary,
            ),
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}
