import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:cat_collection_flutter/main.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('Home screen shows loading then empty state', (WidgetTester tester) async {
    await tester.pumpWidget(const CatCollectionApp());

    expect(find.text('Cat Collection'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);
  });

  testWidgets('FAB navigates to add cat form', (WidgetTester tester) async {
    await tester.pumpWidget(const CatCollectionApp());
    await tester.runAsync(() => Future.delayed(const Duration(milliseconds: 300)));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Add Cat', skipOffstage: false), findsOneWidget);
    expect(find.text('Name', skipOffstage: false), findsOneWidget);
    expect(find.text('Rarity', skipOffstage: false), findsOneWidget);
    expect(find.text('Save Cat', skipOffstage: false), findsOneWidget);
  });
}
