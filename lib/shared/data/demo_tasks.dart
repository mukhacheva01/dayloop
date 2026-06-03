import '../models/task_item.dart';

const demoTasks = <TaskItem>[
  TaskItem(
    id: 'task-1',
    title: 'Подготовить план недели',
    timeLabel: '10:30',
    note: 'Собрать 3 ключевые задачи и разложить их по времени.',
    priority: TaskPriority.high,
    isRecurring: false,
    isCompleted: false,
  ),
  TaskItem(
    id: 'task-2',
    title: 'Отправить сообщение клиенту',
    timeLabel: '13:00',
    note: 'Подтвердить сроки и договориться о следующем шаге.',
    priority: TaskPriority.medium,
    isRecurring: false,
    isCompleted: true,
  ),
  TaskItem(
    id: 'task-3',
    title: 'Разобрать входящие',
    timeLabel: '18:00',
    note: '15 минут на почту и мессенджеры без перегрузки.',
    priority: TaskPriority.low,
    isRecurring: true,
    isCompleted: false,
  ),
];
