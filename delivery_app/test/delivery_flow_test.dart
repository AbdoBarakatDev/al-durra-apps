// End-to-end flow tests for the driver demo (all data is local).

import 'package:al_durra_delivery/main.dart';
import 'package:al_durra_delivery/screens/support_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _bootToDashboard(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1290, 2796);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const AlDurraDeliveryApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Skip'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('accept an order, pick it up and complete the delivery',
      (WidgetTester tester) async {
    await _bootToDashboard(tester);

    expect(find.text('Dashboard'), findsWidgets);

    // Accept the incoming order -> pickup screen.
    await tester.tap(find.text('Accept order').hitTestable().first);
    await tester.pumpAndSettle();
    expect(find.text('Confirm pickup'), findsWidgets);

    // Confirm pickup -> delivery screen.
    await tester.tap(find.text('Confirm pickup').hitTestable());
    await tester.pumpAndSettle();
    expect(find.text('On the way'), findsWidgets);

    // The first order's demo code is 4271.
    await tester.enterText(find.byType(TextField), '4271');
    await tester.tap(find.text('Complete delivery'));
    await tester.pumpAndSettle();
    expect(find.text('Delivery complete'), findsWidgets);

    // Back to the dashboard, then check earnings were credited.
    await tester.tap(find.text('Back to dashboard'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.account_balance_wallet_outlined));
    await tester.pumpAndSettle();
    expect(find.textContaining('1,385'), findsWidgets);
  });

  testWidgets('wrong OTP keeps the delivery open', (WidgetTester tester) async {
    await _bootToDashboard(tester);

    await tester.tap(find.text('Accept order').hitTestable().first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm pickup').hitTestable());
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), '0000');
    await tester.tap(find.text('Complete delivery'));
    await tester.pumpAndSettle();

    expect(find.text('Incorrect code, try again.'), findsOneWidget);
    expect(find.text('Delivery complete'), findsNothing);
  });

  testWidgets('driver app switches to Arabic and stays usable',
      (WidgetTester tester) async {
    await _bootToDashboard(tester);

    await tester.tap(find.byIcon(Icons.support_agent_outlined));
    await tester.pumpAndSettle();

    final scrollable = find.descendant(
      of: find.byType(SupportScreen),
      matching: find.byType(Scrollable),
    );
    final languageSwitch = find.byType(Switch).hitTestable();
    await tester.scrollUntilVisible(
      find.text('Language'),
      300,
      scrollable: scrollable.first,
    );
    await tester.pumpAndSettle();
    await tester.tap(languageSwitch.first);
    await tester.pumpAndSettle();

    expect(find.text('الدعم'), findsWidgets);

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });
}
