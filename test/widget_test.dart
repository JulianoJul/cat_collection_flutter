import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cat_collection_flutter/main.dart';

void main() {
  testWidgets('Home screen shows empty state', (WidgetTester tester) async {
    await tester.pumpWidget(const CatCollectionApp());

    expect(find.text('Cat Collection'), findsOneWidget);
    expect(find.text('No cats yet'), findsOneWidget);
    expect(find.text('Tap + to add your first cat'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('FAB shows add dialog', (WidgetTester tester) async {
    await tester.pumpWidget(const CatCollectionApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Add Cat'), findsOneWidget);
    expect(find.text('Form coming soon!'), findsOneWidget);
  });
}
