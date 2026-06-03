import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:dayloop/app/app.dart';

void main() {
  testWidgets('start button opens today screen', (WidgetTester tester) async {
    await tester.pumpWidget(const DayloopApp());

    await tester.tap(find.byKey(const Key('start-button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('today-screen-title')), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
  });

  testWidgets('create habit flow adds a new habit', (WidgetTester tester) async {
    await tester.pumpWidget(const DayloopApp());

    await tester.tap(find.byKey(const Key('start-button')));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.byKey(const Key('create-habit-button')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('create-habit-button')));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('create-habit-field')), findsOneWidget);
    await tester.enterText(
      find.byKey(const Key('create-habit-field')),
      'Вечернее чтение',
    );
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('create-habit-field')), findsNothing);
  });

  testWidgets('tasks screen supports creating a task with time and priority', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DayloopApp());

    await tester.tap(find.byKey(const Key('start-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.checklist_rounded));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('tasks-screen-title')), findsOneWidget);
    await tester.tap(find.byKey(const Key('create-task-button')));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const Key('create-task-field')),
      'Купить продукты',
    );
    await tester.tap(find.byKey(const Key('task-time-08:00')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Высокая'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Добавить').last);
    await tester.pumpAndSettle();

    expect(find.text('Купить продукты'), findsWidgets);
    expect(find.textContaining('08:00'), findsWidgets);
    expect(find.textContaining('Высокий'), findsWidgets);
  });

  testWidgets('calendar and habit detail navigation work', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DayloopApp());

    await tester.tap(find.byKey(const Key('start-button')));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.calendar_month_rounded));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('calendar-screen-title')), findsOneWidget);

    await tester.tap(find.byIcon(Icons.home_rounded));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.byKey(const Key('habit-card-Утренняя прогулка')),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.byKey(const Key('habit-card-Утренняя прогулка')));
    await tester.pumpAndSettle();

    expect(find.text('История недели'), findsOneWidget);
  });

  testWidgets('settings allow switching theme mode', (WidgetTester tester) async {
    await tester.pumpWidget(const DayloopApp());

    await tester.tap(find.byKey(const Key('start-button')));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.tune_rounded));
    await tester.pumpAndSettle();

    expect(find.byKey(const Key('settings-screen-title')), findsOneWidget);
    await tester.tap(find.text('Темная'));
    await tester.pumpAndSettle();

    expect(find.text('Тема оформления'), findsOneWidget);
  });
}
