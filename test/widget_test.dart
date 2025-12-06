import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:counter_app_plus/main.dart';

void main() {
  testWidgets('Counter increments test', (WidgetTester tester) async {
    // 1. Build our app and trigger a frame
    await tester.pumpWidget(const MyApp());

    // 2. Verify that our counter starts at 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // 3. Find the increment button by icon and tap it
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump(); // Rebuild the widget after the state has changed

    // 4. Verify that counter incremented
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('Counter decrements test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Start at 0
    expect(find.text('0'), findsOneWidget);

    // First increment to 1
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('1'), findsOneWidget);

    // Then decrement back to 0
    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);
  });

  testWidgets('Reset button test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Increment to 3
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    expect(find.text('3'), findsOneWidget);

    // Tap reset button
    await tester.tap(find.text('Reset Counter'));
    await tester.pump();

    // Should be back to 0
    expect(find.text('0'), findsOneWidget);
    expect(find.text('3'), findsNothing);
  });

  testWidgets('App title appears', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Counter App Plus'), findsOneWidget);
  });

  testWidgets('All buttons are present', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    expect(find.text('Tambah'), findsWidgets);
    expect(find.text('Kurangi'), findsOneWidget);
    expect(find.text('Reset Counter'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsWidgets);
    expect(find.byIcon(Icons.remove), findsOneWidget);
  });
}