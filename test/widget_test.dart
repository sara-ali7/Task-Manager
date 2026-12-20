import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:task_manager/main.dart';

void main() {
  testWidgets('Add, edit, complete, and delete a task', (tester) async {
    await tester.pumpWidget(const TaskManagerApp());

    // Initial empty state.
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('No tasks yet'), findsOneWidget);

    // Add a task.
    await tester.tap(find.text('Add task'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Buy milk',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Description (optional)'),
      '2 cartons from the corner store',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Add task'));
    await tester.pumpAndSettle();

    expect(find.text('Buy milk'), findsOneWidget);
    expect(find.text('No tasks yet'), findsNothing);

    // Open details and edit the task.
    await tester.tap(find.text('Buy milk'));
    await tester.pumpAndSettle();
    expect(find.text('Task details'), findsOneWidget);

    await tester.tap(find.byTooltip('Edit task'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Title'),
      'Buy oat milk',
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(FilledButton, 'Save changes'));
    await tester.pumpAndSettle();

    expect(find.text('Buy oat milk'), findsOneWidget);

    // Mark as completed and verify in Completed tab.
    await tester.tap(find.text('Mark as completed'));
    await tester.pumpAndSettle();
    expect(find.text('Completed'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('No tasks yet'), findsOneWidget);

    await tester.tap(find.text('Completed'));
    await tester.pumpAndSettle();
    expect(find.text('1 done'), findsOneWidget);
    expect(find.text('Buy oat milk'), findsOneWidget);

    // Delete the task with confirmation.
    await tester.tap(find.byTooltip('Delete task'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Delete'));
    await tester.pumpAndSettle();

    expect(find.text('Nothing completed yet'), findsOneWidget);
  });
}
