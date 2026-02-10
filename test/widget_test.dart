import 'package:flutter_test/flutter_test.dart';

import 'package:ukrainian_learning/main.dart';

void main() {
  testWidgets('App renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Verify the app title is displayed
    expect(find.text('Вивчай Українську'), findsOneWidget);
    expect(find.text('Learn Ukrainian'), findsOneWidget);

    // Verify category cards are present
    expect(find.text('Голосні'), findsOneWidget);
    expect(find.text('Приголосні'), findsOneWidget);
    expect(find.text('Склади'), findsOneWidget);
  });
}
