import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('affiche le tableau de bord puis navigue vers categories', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ExpensePrototypeApp());

    expect(find.text('Tableau De Bord'), findsOneWidget);
    expect(find.text('Bonjour ASMA'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.payments_rounded).last);
    await tester.pump();

    expect(find.text('Catégories'), findsOneWidget);
    expect(find.text('+ Ajouter une catégorie'), findsOneWidget);
  });
}
