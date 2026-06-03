import 'package:flutter/material.dart';

enum TaskPriority { low, medium, high }

class TaskItem {
  const TaskItem({
    required this.id,
    required this.title,
    required this.timeLabel,
    required this.note,
    required this.priority,
    required this.isRecurring,
    required this.isCompleted,
  });

  final String id;
  final String title;
  final String timeLabel;
  final String note;
  final TaskPriority priority;
  final bool isRecurring;
  final bool isCompleted;

  Color get accentColor {
    switch (priority) {
      case TaskPriority.low:
        return const Color(0xFF7E9181);
      case TaskPriority.medium:
        return const Color(0xFF94849B);
      case TaskPriority.high:
        return const Color(0xFFB06C78);
    }
  }

  String get priorityLabel {
    switch (priority) {
      case TaskPriority.low:
        return 'Низкий';
      case TaskPriority.medium:
        return 'Средний';
      case TaskPriority.high:
        return 'Высокий';
    }
  }

  TaskItem copyWith({
    String? id,
    String? title,
    String? timeLabel,
    String? note,
    TaskPriority? priority,
    bool? isRecurring,
    bool? isCompleted,
  }) {
    return TaskItem(
      id: id ?? this.id,
      title: title ?? this.title,
      timeLabel: timeLabel ?? this.timeLabel,
      note: note ?? this.note,
      priority: priority ?? this.priority,
      isRecurring: isRecurring ?? this.isRecurring,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}
