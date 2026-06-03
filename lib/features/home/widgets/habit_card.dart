import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../shared/models/habit_preview.dart';

class HabitCard extends StatelessWidget {
  const HabitCard(
    this.habit, {
    required this.onTap,
    required this.onToggle,
    super.key,
  });

  final HabitPreview habit;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Material(
        key: Key('habit-card-${habit.title}'),
        color: scheme.surface,
        borderRadius: BorderRadius.circular(26),
        child: InkWell(
          borderRadius: BorderRadius.circular(26),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: habit.color.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Icon(habit.icon, color: habit.color),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(habit.title, style: theme.textTheme.titleMedium),
                      const SizedBox(height: 4),
                      Text(habit.subtitle, style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: habit.progress,
                          minHeight: 8,
                          backgroundColor: scheme.surfaceContainerHighest,
                          color: habit.color,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    IconButton(
                      onPressed: onToggle,
                      style: IconButton.styleFrom(
                        backgroundColor: habit.completedToday
                            ? AppColors.success.withValues(alpha: 0.16)
                            : scheme.surfaceContainerHighest,
                      ),
                      icon: Icon(
                        habit.completedToday
                            ? Icons.check_rounded
                            : Icons.radio_button_unchecked_rounded,
                        size: 18,
                        color: habit.completedToday
                            ? AppColors.success
                            : scheme.onSurface.withValues(alpha: 0.58),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '${habit.streakDays} дн.',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: scheme.secondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
