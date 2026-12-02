import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:surgam_partner_app/main.dart';

void main() {
  testWidgets('Partner login screen is visible', (WidgetTester tester) async {
    await tester.pumpWidget(const SurgamPartnerApp());
    expect(find.text('Surgam Capital'), findsOneWidget);
    expect(find.text('MFD Partner Portal'), findsOneWidget);
  });

  testWidgets('Mock login opens bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SurgamPartnerApp());
    await tester.enterText(find.byType(TextField).at(0), 'rahul');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Rahul'), findsOneWidget);
    expect(find.text('Leads'), findsOneWidget);
  });
}
