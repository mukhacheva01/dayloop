import 'package:flutter/material.dart';

class HabitPreview {
  const HabitPreview({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.progress,
    required this.streakDays,
    required this.completedToday,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final double progress;
  final int streakDays;
  final bool completedToday;

  HabitPreview copyWith({
    String? title,
    String? subtitle,
    IconData? icon,
    Color? color,
    double? progress,
    int? streakDays,
    bool? completedToday,
  }) {
    return HabitPreview(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      progress: progress ?? this.progress,
      streakDays: streakDays ?? this.streakDays,
      completedToday: completedToday ?? this.completedToday,
    );
  }
}
