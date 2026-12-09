import 'package:clean_tasks/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


Future<void> pumpApp(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1200, 2000);
  tester.view.devicePixelRatio = 1;

  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    const ProviderScope(
      child: CleanTasksApp(),
    ),
  );

  await tester.pumpAndSettle();
}

void main() {
  group('Clean Tasks App Tests', () {

    testWidgets('Home screen displays initial tasks', (tester) async {
      await pumpApp(tester);

      expect(find.text('My Tasks'), findsOneWidget);
      expect(find.text('Today'), findsOneWidget);

      expect(
        find.text('Review project requirements'),
        findsOneWidget,
      );

      expect(
        find.text('Build the home screen'),
        findsOneWidget,
      );

      expect(
        find.text('1 of 3 tasks completed'),
        findsOneWidget,
      );
    });

    testWidgets('Navigate to Add Task screen', (tester) async {
      await pumpApp(tester);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      expect(find.text('Add new task'), findsOneWidget);
      expect(find.text('What needs to be done?'), findsOneWidget);
      expect(find.text('Save task'), findsOneWidget);
    });

    testWidgets('Add a new task successfully', (tester) async {
      await pumpApp(tester);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byType(TextFormField),
        'Learn Flutter Testing',
      );

      await tester.tap(find.text('Save task'));
      await tester.pumpAndSettle();

      expect(find.text('My Tasks'), findsOneWidget);
      expect(find.text('Learn Flutter Testing'), findsOneWidget);
      expect(find.text('1 of 4 tasks completed'), findsOneWidget);
    });

    testWidgets('Validate empty task title', (tester) async {
      await pumpApp(tester);

      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Save task'));
      await tester.pumpAndSettle();

      expect(
        find.text('Please enter a task title'),
        findsOneWidget,
      );
    });

    testWidgets('Toggle task completion', (tester) async {
      await pumpApp(tester);

      final taskTitle = find.text('Build the home screen');

      expect(taskTitle, findsOneWidget);

      final taskRow = find.ancestor(
        of: taskTitle,
        matching: find.byType(Row),
      ).first;

      final checkbox = find.descendant(
        of: taskRow,
        matching: find.byType(Checkbox),
      );

      await tester.tap(checkbox);
      await tester.pumpAndSettle();

      expect(
        find.text('2 of 3 tasks completed'),
        findsOneWidget,
      );
    });
  });
}
