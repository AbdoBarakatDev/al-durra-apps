// Smoke test for the Al Durra customer demo app.
//
// The app is fully local (no backend), so this test only verifies that the
// splash screen boots and the walkthrough can be skipped into the home shell.

import 'package:al_durra_demo/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('splash boots, onboarding appears, skip opens home',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1290, 2796);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const AlDurraClientApp());
    await tester.pump();

    // Splash wordmark is visible immediately.
    expect(find.text('Al Durra Electronics'), findsWidgets);

    // Let the splash finish and hand over to onboarding.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Everything tech, one store'), findsOneWidget);

    // Skip onboarding and land on the home shell.
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.text('Al Durra'), findsWidgets);
  });
}
