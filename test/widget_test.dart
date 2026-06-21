import 'package:ecom_test/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App launches and shows splash screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('GoNow Shop'), findsOneWidget);
    expect(find.text('Your one-stop shop'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    // App icon is visible
    expect(find.byIcon(Icons.shopping_bag_rounded), findsOneWidget);
  });
}
