import 'package:flutter/material.dart';

import '../../../shared/models/schedule_entry.dart';
import '../widgets/schedule_timeline_card.dart';

class CalendarScreen extends StatefulWidget {
  const CalendarScreen({
    required this.entries,
    super.key,
  });

  final List<ScheduleEntry> entries;

  @override
  State<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends State<CalendarScreen> {
  late DateTime _visibleMonth;
  late DateTime _selectedDay;

  static const _monthNames = [
    'январь',
    'февраль',
    'март',
    'апрель',
    'май',
    'июнь',
    'июль',
    'август',
    'сентябрь',
    'октябрь',
    'ноябрь',
    'декабрь',
  ];

  static const _weekLabels = ['Пн', 'Вт', 'Ср', 'Чт', 'Пт', 'Сб', 'Вс'];

  @override
  void initState() {
    super.initState();
    final initialDate =
        widget.entries.isNotEmpty ? widget.entries.first.date : DateTime.now();
    _selectedDay = DateUtils.dateOnly(initialDate);
    _visibleMonth = DateTime(_selectedDay.year, _selectedDay.month);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final selectedEntries = _entriesForDay(_selectedDay);
    final monthDays = _buildMonthDays(_visibleMonth);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 140),
        children: [
          Text(
            'Календарь',
            key: const Key('calendar-screen-title'),
            style: theme.textTheme.displayMedium,
          ),
          const SizedBox(height: 10),
          Text(
            'Выбери день и посмотри полный список привычек и задач по времени.',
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
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: _showPreviousMonth,
                      icon: const Icon(Icons.chevron_left_rounded),
                    ),
                    Expanded(
                      child: Text(
                        '${_monthNames[_visibleMonth.month - 1]} ${_visibleMonth.year}',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      onPressed: _showNextMonth,
                      icon: const Icon(Icons.chevron_right_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: _weekLabels.map((label) {
                    return Expanded(
                      child: Center(
                        child: Text(label, style: theme.textTheme.bodyMedium),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: monthDays.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.94,
                  ),
                  itemBuilder: (context, index) {
                    final day = monthDays[index];
                    final isCurrentMonth = day.month == _visibleMonth.month;
                    final isSelected = DateUtils.isSameDay(day, _selectedDay);
                    final dayEntries = _entriesForDay(day);

                    return InkWell(
                      borderRadius: BorderRadius.circular(18),
                      onTap: () => _selectDay(day),
                      child: Container(
                        decoration: BoxDecoration(
                          color: isSelected
                              ? scheme.primary
                              : scheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: isSelected
                                ? scheme.primary
                                : scheme.outline.withValues(alpha: 0.18),
                          ),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 8,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${day.day}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: isSelected
                                    ? scheme.onPrimary
                                    : isCurrentMonth
                                        ? scheme.onSurface
                                        : scheme.onSurface.withValues(alpha: 0.34),
                              ),
                            ),
                            SizedBox(
                              height: 8,
                              child: dayEntries.isEmpty
                                  ? null
                                  : Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: List.generate(
                                        dayEntries.length > 3 ? 3 : dayEntries.length,
                                        (dotIndex) => Container(
                                          width: 6,
                                          height: 6,
                                          margin: EdgeInsets.only(
                                            right: dotIndex == 2 ? 0 : 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: isSelected
                                                ? scheme.onPrimary
                                                : scheme.primary,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'План на ${_selectedDay.day} ${_monthNames[_selectedDay.month - 1]}',
                  style: theme.textTheme.titleLarge,
                ),
              ),
              Text(
                '${selectedEntries.length} событий',
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (selectedEntries.isEmpty)
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Text(
                'На этот день ничего не запланировано. Можно оставить его свободным или добавить новое дело.',
                style: theme.textTheme.bodyMedium,
              ),
            )
          else
            ...selectedEntries.map((entry) => ScheduleTimelineCard(entry: entry)),
        ],
      ),
    );
  }

  void _showPreviousMonth() {
    setState(() {
      _visibleMonth = DateTime(_visibleMonth.year, _visibleMonth.month - 1);
    });
  }

  void _showNextMonth() {
    setState(() {
      _visibleMonth = DateTime(_visibleMonth.year, _visibleMonth.month + 1);
    });
  }

  void _selectDay(DateTime day) {
    setState(() {
      _selectedDay = DateUtils.dateOnly(day);
      _visibleMonth = DateTime(day.year, day.month);
    });
  }

  List<DateTime> _buildMonthDays(DateTime month) {
    final firstDayOfMonth = DateTime(month.year, month.month, 1);
    final leadingDays = firstDayOfMonth.weekday - DateTime.monday;
    final firstGridDay = firstDayOfMonth.subtract(Duration(days: leadingDays));

    return List<DateTime>.generate(
      42,
      (index) => DateTime(
        firstGridDay.year,
        firstGridDay.month,
        firstGridDay.day + index,
      ),
    );
  }

  List<ScheduleEntry> _entriesForDay(DateTime day) {
    final items = widget.entries.where((entry) => entry.occursOn(day)).toList();
    items.sort((a, b) => a.timeRange.compareTo(b.timeRange));
    return items;
  }
}
