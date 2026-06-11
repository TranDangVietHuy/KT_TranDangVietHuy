import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kt_trandangviethuy/main.dart';

void main() {
  testWidgets('shows product list', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Products'), findsOneWidget);
    expect(find.text('iPhone 15'), findsOneWidget);
    expect(find.text('Samsung Galaxy S24'), findsOneWidget);
    expect(find.text('MacBook Air'), findsOneWidget);
    expect(find.text('Search products...'), findsOneWidget);
  });

  testWidgets('opens product detail from product card', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('iPhone 15'));
    await tester.pump();

    expect(find.text('Product Detail'), findsWidgets);
    expect(find.byIcon(Icons.arrow_back), findsOneWidget);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pump();

    expect(find.text('Products'), findsOneWidget);
  });
}
