# Модели данных Dayloop

## Habit

Привычка — это повторяющееся действие, где важны регулярность и история.

Поля:

- `id`
- `title`
- `subtitle`
- `frequencyType`
- `scheduledTime`
- `iconCode`
- `colorHex`
- `completedToday`
- `currentStreak`
- `bestStreak`

## Task

Задача — это одноразовое или повторяющееся дело, которое можно привязать ко времени.

Поля:

- `id`
- `title`
- `note`
- `scheduledDateTime`
- `priority`
- `status`
- `isRecurring`

## ScheduleEntry

Служебная модель, которая объединяет привычки и задачи в одном таймлайне календаря.

Поля:

- `id`
- `title`
- `timeRange`
- `kind`
- `accentColor`
- `isCompleted`

## Возможные enum-типы

### TaskPriority

- `low`
- `medium`
- `high`

### TaskStatus

- `planned`
- `inProgress`
- `done`

### ScheduleKind

- `habit`
- `task`
