import 'package:bmi/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BMI Calculator navigation and calculation flow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('BMI Calculator'), findsOneWidget);
    expect(find.text('Male'), findsOneWidget);
    expect(find.text('Female'), findsOneWidget);
    expect(find.text('150'), findsOneWidget);
    expect(find.text('60'), findsOneWidget);
    expect(find.text('26'), findsOneWidget);
    expect(find.text('Calculate'), findsOneWidget);

    await tester.tap(find.text('Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('Your Result'), findsOneWidget);
    expect(find.text('Overweight'), findsOneWidget);
    expect(find.text('26.7'), findsOneWidget);
    expect(find.text('Re - Calculate'), findsOneWidget);

    await tester.tap(find.text('Re - Calculate'));
    await tester.pumpAndSettle();

    expect(find.text('Calculate'), findsOneWidget);
  });
}
