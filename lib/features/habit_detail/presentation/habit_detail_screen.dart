import 'package:flutter/material.dart';

import '../../../shared/models/habit_preview.dart';

class HabitDetailScreen extends StatelessWidget {
  const HabitDetailScreen({
    required this.habit,
    super.key,
  });

  final HabitPreview habit;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 140),
        children: [
          Text('Привычка', style: theme.textTheme.displayMedium),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(32),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: habit.color.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(
                    habit.icon,
                    color: habit.color,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 18),
                Text(habit.title, style: theme.textTheme.titleLarge),
                const SizedBox(height: 8),
                Text(habit.subtitle, style: theme.textTheme.bodyMedium),
                const SizedBox(height: 22),
                _DetailMetrics(habit: habit),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: scheme.primary,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'История недели',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                const Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _DayPill(day: 'Пн', done: true),
                    _DayPill(day: 'Вт', done: true),
                    _DayPill(day: 'Ср', done: true),
                    _DayPill(day: 'Чт', done: true),
                    _DayPill(day: 'Пт', done: false),
                    _DayPill(day: 'Сб', done: true),
                    _DayPill(day: 'Вс', done: true),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailMetrics extends StatelessWidget {
  const _DetailMetrics({required this.habit});

  final HabitPreview habit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _MetricCard(
            label: 'Текущий streak',
            value: '${habit.streakDays}',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _MetricCard(
            label: 'Лучший результат',
            value: '${habit.streakDays + 9}',
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 8),
          Text(value, style: theme.textTheme.headlineMedium),
        ],
      ),
    );
  }
}

class _DayPill extends StatelessWidget {
  const _DayPill({
    required this.day,
    required this.done,
  });

  final String day;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: 54,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: done
            ? scheme.onPrimary.withValues(alpha: 0.16)
            : scheme.onPrimary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            day,
            style: TextStyle(color: scheme.onPrimary),
          ),
          const SizedBox(height: 8),
          Icon(
            done ? Icons.check_rounded : Icons.remove_rounded,
            color: scheme.onPrimary,
            size: 18,
          ),
        ],
      ),
    );
  }
}
