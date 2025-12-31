// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:simple_todo/main.dart';

void main() {
  testWidgets('Todo app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SimpleTodoApp());

    // Verify that the app title is present.
    expect(find.text('Simple Todo'), findsOneWidget);
    
    // Verify that the hint text is present.
    expect(find.text('Enter a task...'), findsOneWidget);
    
    // Verify that the empty state message is present.
    expect(find.text('No tasks yet. Add one above!'), findsOneWidget);

    // Test adding a task.
    await tester.enterText(find.byType(TextField), 'Test task');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify the task was added.
    expect(find.text('Test task'), findsOneWidget);
    expect(find.text('No tasks yet. Add one above!'), findsNothing);
  });
}
