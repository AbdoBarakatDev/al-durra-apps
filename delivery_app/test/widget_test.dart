// Smoke test for the Al Durra Delivery demo app.

import 'package:al_durra_delivery/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('truck splash boots, onboarding appears, skip opens dashboard',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1290, 2796);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AlDurraDeliveryApp());
    await tester.pump();

    expect(find.text('Al Durra Delivery'), findsWidgets);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Welcome, driver'), findsOneWidget);

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Dashboard'), findsWidgets);
  });
}
