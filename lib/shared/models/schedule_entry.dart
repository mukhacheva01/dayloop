import 'package:flutter/material.dart';

enum ScheduleKind { habit, task }

class ScheduleEntry {
  ScheduleEntry({
    required this.title,
    required this.timeRange,
    required this.date,
    required this.kind,
    required this.color,
    required this.isDone,
    required this.note,
  });

  final String title;
  final String timeRange;
  final DateTime date;
  final ScheduleKind kind;
  final Color color;
  final bool isDone;
  final String note;

  String get kindLabel => kind == ScheduleKind.habit ? 'Привычка' : 'Задача';

  bool occursOn(DateTime day) => DateUtils.isSameDay(date, day);
}
