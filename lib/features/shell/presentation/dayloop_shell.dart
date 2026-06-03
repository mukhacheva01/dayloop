import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../shared/data/demo_habits.dart';
import '../../../shared/data/demo_schedule.dart';
import '../../../shared/data/demo_tasks.dart';
import '../../../shared/models/habit_preview.dart';
import '../../../shared/models/schedule_entry.dart';
import '../../../shared/models/task_item.dart';
import '../../calendar/presentation/calendar_screen.dart';
import '../../habit_detail/presentation/habit_detail_screen.dart';
import '../../home/presentation/home_screen.dart';
import '../../onboarding/presentation/onboarding_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../../statistics/presentation/statistics_screen.dart';
import '../../tasks/presentation/tasks_screen.dart';

class DayloopShell extends StatefulWidget {
  const DayloopShell({
    required this.themeMode,
    required this.onThemeModeChanged,
    super.key,
  });

  final ThemeMode themeMode;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  @override
  State<DayloopShell> createState() => _DayloopShellState();
}

class _DayloopShellState extends State<DayloopShell> {
  bool _showOnboarding = true;
  int _currentIndex = 0;
  late List<HabitPreview> _habits = List<HabitPreview>.from(demoHabits);
  late List<TaskItem> _tasks = List<TaskItem>.from(demoTasks);
  late List<ScheduleEntry> _scheduleEntries =
      List<ScheduleEntry>.from(demoSchedule);

  void _goToTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _handleStart() {
    setState(() {
      _showOnboarding = false;
      _currentIndex = 0;
    });
  }

  void _openHabit(HabitPreview habit) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(),
          body: HabitDetailScreen(habit: habit),
        ),
      ),
    );
  }

  void _toggleHabit(HabitPreview habit) {
    setState(() {
      final index = _habits.indexWhere((item) => item.title == habit.title);
      if (index < 0) {
        return;
      }

      final toggled = !habit.completedToday;
      _habits[index] = habit.copyWith(
        completedToday: toggled,
        progress: toggled ? 1 : 0.35,
        streakDays: toggled
            ? habit.streakDays + 1
            : (habit.streakDays > 0 ? habit.streakDays - 1 : 0),
      );
    });
  }

  void _toggleTask(TaskItem task) {
    setState(() {
      final index = _tasks.indexWhere((item) => item.id == task.id);
      if (index < 0) {
        return;
      }

      _tasks[index] = task.copyWith(isCompleted: !task.isCompleted);
    });
  }

  Future<void> _showCreateHabitSheet() async {
    final controller = TextEditingController();
    final createdTitle = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _CreationSheet(
          title: 'Новая привычка',
          subtitle:
              'Добавь короткий ритуал, который легко повторять каждый день.',
          fieldKey: const Key('create-habit-field'),
          hintText: 'Например: 10 минут чтения',
          actionLabel: 'Сохранить',
          controller: controller,
        );
      },
    );

    if (createdTitle == null || createdTitle.isEmpty) {
      return;
    }

    setState(() {
      _habits = [
        HabitPreview(
          title: createdTitle,
          subtitle: '21:00 • маленький шаг к устойчивому ритму',
          icon: Icons.nightlight_round,
          color: AppColors.mauve,
          progress: 0,
          streakDays: 0,
          completedToday: false,
        ),
        ..._habits,
      ];

      _scheduleEntries = [
        ScheduleEntry(
          title: createdTitle,
          timeRange: '21:00 - 21:20',
          date: DateTime.now(),
          kind: ScheduleKind.habit,
          color: AppColors.mauve,
          isDone: false,
          note: 'Новая привычка уже добавлена в вечерний ритм дня.',
        ),
        ..._scheduleEntries,
      ];

      _currentIndex = 0;
    });
  }

  Future<void> _showCreateTaskSheet() async {
    final createdTask = await showModalBottomSheet<_TaskDraft>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => const _TaskCreationSheet(),
    );

    if (createdTask == null || createdTask.title.isEmpty) {
      return;
    }

    setState(() {
      final color = switch (createdTask.priority) {
        TaskPriority.low => AppColors.sage,
        TaskPriority.medium => AppColors.mauve,
        TaskPriority.high => AppColors.peach,
      };

      _tasks = [
        TaskItem(
          id: 'task-${_tasks.length + 1}',
          title: createdTask.title,
          timeLabel: createdTask.timeLabel,
          note:
              'Приоритет: ${createdTask.priorityLabel.toLowerCase()}. Новая задача добавлена в ритм дня.',
          priority: createdTask.priority,
          isRecurring: false,
          isCompleted: false,
        ),
        ..._tasks,
      ];

      _scheduleEntries = [
        ScheduleEntry(
          title: createdTask.title,
          timeRange: '${createdTask.timeLabel} - ${_endTime(createdTask.timeLabel)}',
          date: DateTime.now(),
          kind: ScheduleKind.task,
          color: color,
          isDone: false,
          note:
              'Задача с уровнем важности "${createdTask.priorityLabel.toLowerCase()}" уже отражена в календаре дня.',
        ),
        ..._scheduleEntries,
      ];

      _currentIndex = 1;
    });
  }

  String _endTime(String startTime) {
    final parts = startTime.split(':');
    if (parts.length != 2) {
      return startTime;
    }

    final hour = int.tryParse(parts[0]);
    final minute = int.tryParse(parts[1]);
    if (hour == null || minute == null) {
      return startTime;
    }

    final totalMinutes = hour * 60 + minute + 30;
    final endHour = (totalMinutes ~/ 60) % 24;
    final endMinute = totalMinutes % 60;
    return '${endHour.toString().padLeft(2, '0')}:${endMinute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    if (_showOnboarding) {
      return OnboardingScreen(onStart: _handleStart);
    }

    final scheme = Theme.of(context).colorScheme;
    final screens = [
      HomeScreen(
        habits: _habits,
        tasks: _tasks,
        onCreateHabit: _showCreateHabitSheet,
        onOpenHabit: _openHabit,
        onToggleHabit: _toggleHabit,
        onCreateTask: _showCreateTaskSheet,
        onToggleTask: _toggleTask,
      ),
      TasksScreen(
        tasks: _tasks,
        onCreateTask: _showCreateTaskSheet,
        onToggleTask: _toggleTask,
      ),
      CalendarScreen(entries: _scheduleEntries),
      const StatisticsScreen(),
      SettingsScreen(
        themeMode: widget.themeMode,
        onThemeModeChanged: widget.onThemeModeChanged,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: Theme.of(context).shadowColor,
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: _goToTab,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Сегодня',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.checklist_rounded),
              label: 'Задачи',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_rounded),
              label: 'Календарь',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart_rounded),
              label: 'Прогресс',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.tune_rounded),
              label: 'Настройки',
            ),
          ],
        ),
      ),
    );
  }
}

class _CreationSheet extends StatelessWidget {
  const _CreationSheet({
    required this.title,
    required this.subtitle,
    required this.fieldKey,
    required this.hintText,
    required this.actionLabel,
    required this.controller,
  });

  final String title;
  final String subtitle;
  final Key fieldKey;
  final String hintText;
  final String actionLabel;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.only(
        left: 18,
        right: 18,
        top: 18,
        bottom: MediaQuery.of(context).viewInsets.bottom + 18,
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 10),
              Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
              const SizedBox(height: 18),
              TextField(
                key: fieldKey,
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: hintText,
                  border: const OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(controller.text.trim());
                  },
                  child: Text(actionLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TaskDraft {
  const _TaskDraft({
    required this.title,
    required this.timeLabel,
    required this.priority,
  });

  final String title;
  final String timeLabel;
  final TaskPriority priority;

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
}

class _TaskCreationSheet extends StatefulWidget {
  const _TaskCreationSheet();

  @override
  State<_TaskCreationSheet> createState() => _TaskCreationSheetState();
}

class _TaskCreationSheetState extends State<_TaskCreationSheet> {
  final TextEditingController _controller = TextEditingController();
  String _selectedTime = '19:30';
  TaskPriority _selectedPriority = TaskPriority.medium;

  static const _timeOptions = ['08:00', '12:30', '16:00', '19:30'];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        left: 18,
        right: 18,
        top: 18,
        bottom: MediaQuery.of(context).viewInsets.bottom + 18,
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Новая задача', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              Text(
                'Запиши дело и сразу выбери время и важность, чтобы задача выглядела как часть дня, а не как просто заметка.',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 18),
              TextField(
                key: const Key('create-task-field'),
                controller: _controller,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Например: отправить материалы',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 18),
              Text('Время', style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _timeOptions.map((time) {
                  final isSelected = time == _selectedTime;
                  return ChoiceChip(
                    key: Key('task-time-$time'),
                    label: Text(time),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        _selectedTime = time;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 18),
              Text('Важность', style: theme.textTheme.titleMedium),
              const SizedBox(height: 10),
              SegmentedButton<TaskPriority>(
                showSelectedIcon: false,
                segments: const [
                  ButtonSegment<TaskPriority>(
                    value: TaskPriority.low,
                    label: Text('Низкая'),
                  ),
                  ButtonSegment<TaskPriority>(
                    value: TaskPriority.medium,
                    label: Text('Средняя'),
                  ),
                  ButtonSegment<TaskPriority>(
                    value: TaskPriority.high,
                    label: Text('Высокая'),
                  ),
                ],
                selected: {_selectedPriority},
                onSelectionChanged: (selection) {
                  setState(() {
                    _selectedPriority = selection.first;
                  });
                },
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop(
                      _TaskDraft(
                        title: _controller.text.trim(),
                        timeLabel: _selectedTime,
                        priority: _selectedPriority,
                      ),
                    );
                  },
                  child: const Text('Добавить'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
