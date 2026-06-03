import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 140),
        children: [
          Text('Прогресс', style: theme.textTheme.displayMedium),
          const SizedBox(height: 10),
          Text(
            'Недельная динамика и самые устойчивые привычки.',
            style: theme.textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Ритм недели', style: theme.textTheme.titleLarge),
                const SizedBox(height: 20),
                const _BarsRow(),
                const SizedBox(height: 18),
                Text(
                  'Лучший день недели — вторник. В этот день привычки закрываются особенно стабильно.',
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _InsightCard(
            title: 'Самая сильная привычка',
            value: 'Утренняя прогулка',
            caption: '12 дней подряд и 91% выполнения за месяц',
          ),
          const SizedBox(height: 14),
          const _InsightCard(
            title: 'Зона роста',
            value: 'Фокус-сессия',
            caption: 'Стоит сделать вход в задачу проще и сократить стартовый порог',
          ),
        ],
      ),
    );
  }
}

class _BarsRow extends StatelessWidget {
  const _BarsRow();

  @override
  Widget build(BuildContext context) {
    const values = [0.55, 0.92, 0.7, 0.85, 0.48, 0.62, 0.4];
    const labels = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

    return SizedBox(
      height: 180,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(values.length, (index) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    height: 120 * values[index],
                    decoration: BoxDecoration(
                      color: index.isEven ? AppColors.sage : AppColors.mauve,
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(labels[index]),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _InsightCard extends StatelessWidget {
  const _InsightCard({
    required this.title,
    required this.value,
    required this.caption,
  });

  final String title;
  final String value;
  final String caption;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 10),
          Text(value, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(caption, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}
