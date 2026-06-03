import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../models/habit_preview.dart';

const demoHabits = <HabitPreview>[
  HabitPreview(
    title: 'Утренняя прогулка',
    subtitle: '07:30 • 20 минут на воздухе',
    icon: Icons.wb_sunny_rounded,
    color: AppColors.sage,
    progress: 1,
    streakDays: 12,
    completedToday: true,
  ),
  HabitPreview(
    title: 'Стакан воды после пробуждения',
    subtitle: '08:00 • мягкий старт дня',
    icon: Icons.water_drop_rounded,
    color: AppColors.steel,
    progress: 0.7,
    streakDays: 8,
    completedToday: true,
  ),
  HabitPreview(
    title: 'Фокус-сессия без отвлечений',
    subtitle: '18:30 • 45 минут концентрации',
    icon: Icons.auto_awesome_motion_rounded,
    color: AppColors.mauve,
    progress: 0.35,
    streakDays: 4,
    completedToday: false,
  ),
];
