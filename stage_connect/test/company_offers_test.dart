import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:stage_connect/models/user.dart';
import 'package:stage_connect/providers/auth_provider.dart';
import 'package:stage_connect/providers/offer_provider.dart';
import 'package:stage_connect/screens/entreprise/company_offers_screen.dart';

void main() {
  testWidgets('filters the current company offers by status', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_offersApp());

    expect(find.text('Actives · 3'), findsOneWidget);
    expect(find.text('Fermées · 1'), findsOneWidget);
    expect(find.text('Développeur Flutter'), findsOneWidget);

    await tester.tap(find.text('Fermées · 1'));
    await tester.pumpAndSettle();

    expect(find.text('Assistant marketing'), findsOneWidget);
    expect(find.text('Développeur Flutter'), findsNothing);
  });

  testWidgets('publishes a company offer after validating the form', (
    WidgetTester tester,
  ) async {
    _setLargeTestViewport(tester);

    await tester.pumpWidget(_offersApp());
    await tester.tap(find.text('Publier'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).first,
      'Product Designer',
    );
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Web').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).at(1), 'Rabat');
    await tester.enterText(
      find.byType(TextFormField).at(2),
      'Concevoir des interfaces accessibles.',
    );
    await tester.enterText(
      find.byType(TextFormField).at(3),
      'Figma, UX, communication',
    );
    await tester.tap(find.text('Publier l’offre'));
    await tester.pumpAndSettle();

    expect(find.text('Product Designer'), findsOneWidget);
    expect(find.text('Actives · 4'), findsOneWidget);
  });

  testWidgets('edits an offer status and confirms its deletion', (
    WidgetTester tester,
  ) async {
    _setLargeTestViewport(tester);

    await tester.pumpWidget(_offersApp());
    await tester.tap(find.byIcon(Icons.more_horiz).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Modifier'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextFormField).first,
      'Développeur Flutter Senior',
    );
    await tester.tap(find.byType(Switch));
    await tester.tap(find.text('Enregistrer les modifications'));
    await tester.pumpAndSettle();

    expect(find.text('Fermées · 2'), findsOneWidget);
    expect(find.text('Développeur Flutter Senior'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.more_horiz).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Supprimer').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(TextButton, 'Supprimer'));
    await tester.pumpAndSettle();

    expect(find.text('Fermées · 1'), findsOneWidget);
    expect(find.text('Développeur Flutter Senior'), findsNothing);
    expect(find.text('Assistant marketing'), findsOneWidget);
  });
}

Widget _offersApp() {
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create:
            (_) =>
                AuthProvider()
                  ..login('emailentr', '123456', UserType.entreprise),
      ),
      ChangeNotifierProvider(create: (_) => OfferProvider()),
    ],
    child: const MaterialApp(home: CompanyOffersScreen()),
  );
}

void _setLargeTestViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
