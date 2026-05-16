// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:trash_uenr_grp9/database/hive_database.dart';
import 'package:trash_uenr_grp9/main.dart';

void main() {
  testWidgets('TrasH_UENR_GRP9 loads', (WidgetTester tester) async {
    await HiveDatabase.init();
    await tester.pumpWidget(const EcoWasteApp());
    await tester.pumpAndSettle(const Duration(seconds: 3));
    expect(find.text('EcoWaste Manager'), findsOneWidget);
  });
}
