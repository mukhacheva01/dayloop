import 'package:flutter/material.dart';

class DailyFocusCard extends StatelessWidget {
  const DailyFocusCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            scheme.primary,
            scheme.secondary.withValues(alpha: 0.92),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(34),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  color: scheme.onPrimary,
                ),
              ),
              const Spacer(),
              Text(
                'streak 12',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: scheme.onPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(
            'Сегодня важна\nмягкая стабильность.',
            style: theme.textTheme.displayLarge?.copyWith(
              color: scheme.onPrimary,
              height: 0.95,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Ты уже закрыла 2 из 3 привычек. Остался один спокойный шаг.',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: scheme.onPrimary.withValues(alpha: 0.84),
            ),
          ),
        ],
      ),
    );
  }
}
