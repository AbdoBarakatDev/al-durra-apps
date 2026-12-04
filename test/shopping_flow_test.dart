// End-to-end flow tests for the customer demo (all data is local).

import 'package:al_durra_demo/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _bootToHome(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1290, 2796);
  tester.view.devicePixelRatio = 3.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const AlDurraClientApp());
  await tester.pump(const Duration(seconds: 3));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Skip'));
  await tester.pumpAndSettle();
}

Future<void> _addFirstProduct(WidgetTester tester) async {
  // Open the first featured product and add it from the detail sheet.
  final productName = find.text('iPhone 16 Pro Max').first;
  await tester.ensureVisible(productName);
  await tester.pumpAndSettle();
  await tester.tap(productName);
  await tester.pumpAndSettle();
  await tester.tap(find.text('Add to cart'));
  await tester.pumpAndSettle();
  await tester.pageBack();
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('add to cart, checkout and confirm an order',
      (WidgetTester tester) async {
    await _bootToHome(tester);
    await _addFirstProduct(tester);

    // Open the cart from the app bar.
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined).first);
    await tester.pumpAndSettle();
    expect(find.text('Cart'), findsWidgets);

    // Continue to checkout.
    await tester.tap(find.textContaining('Checkout').last);
    await tester.pumpAndSettle();
    expect(find.text('Checkout'), findsWidgets);

    // Place the order with the prefilled demo details.
    await tester.tap(find.textContaining('Place order'));
    await tester.pumpAndSettle();
    expect(find.text('Order confirmed'), findsWidgets);

    // Back to the catalogue.
    await tester.tap(find.text('Continue shopping'));
    await tester.pumpAndSettle();
    expect(find.text('Al Durra'), findsWidgets);
  });

  testWidgets('switching to Arabic rebuilds in RTL', (WidgetTester tester) async {
    await _bootToHome(tester);

    // Open the profile tab.
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    // The language switch is the only switch on the profile screen.
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();

    expect(find.text('حسابي'), findsWidgets);

    final directionality = tester.widget<Directionality>(
      find.byType(Directionality).first,
    );
    expect(directionality.textDirection, TextDirection.rtl);
  });

  testWidgets('cart badge persists a product across tabs',
      (WidgetTester tester) async {
    await _bootToHome(tester);
    await _addFirstProduct(tester);

    await tester.tap(find.byIcon(Icons.grid_view_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Categories'), findsWidgets);

    final badge = tester.widget<Badge>(find.byType(Badge).first);
    expect(badge.isLabelVisible, isTrue);
  });

  testWidgets('five taps on the version label open the demo panel',
      (WidgetTester tester) async {
    await _bootToHome(tester);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    final version = find.text('Version 1.0.0 (build 1)');
    await tester.scrollUntilVisible(
      version,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();

    for (var i = 0; i < 5; i++) {
      await tester.tap(version);
      await tester.pump(const Duration(milliseconds: 120));
    }
    await tester.pumpAndSettle();

    expect(find.text('Demo controls'), findsWidgets);
    expect(find.text('Reset demo data'), findsWidgets);
    expect(find.text('Restart demo'), findsWidgets);
  });

  testWidgets('Arabic flow stays usable end to end',
      (WidgetTester tester) async {
    await _bootToHome(tester);

    // Switch to Arabic from the profile tab.
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    expect(find.text('حسابي'), findsWidgets);

    // Back to the catalogue and add a product.
    await tester.tap(find.byIcon(Icons.home_outlined));
    await tester.pumpAndSettle();

    final productName = find.text('آيفون 16 برو ماكس').first;
    await tester.ensureVisible(productName);
    await tester.pumpAndSettle();
    await tester.tap(productName);
    await tester.pumpAndSettle();
    await tester.tap(find.text('أضف إلى السلة'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();

    // Cart -> checkout -> confirmation, all in Arabic.
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
    await tester.pumpAndSettle();
    expect(find.text('السلة'), findsWidgets);

    final checkout = find.textContaining('إتمام الطلب').hitTestable().last;
    await tester.ensureVisible(checkout);
    await tester.pumpAndSettle();
    await tester.tap(checkout);
    await tester.pumpAndSettle();
    expect(find.text('إتمام الطلب'), findsWidgets);

    final placeOrder = find.textContaining('تأكيد الطلب').hitTestable().last;
    await tester.ensureVisible(placeOrder);
    await tester.pumpAndSettle();
    await tester.tap(placeOrder);
    await tester.pumpAndSettle();
    expect(find.text('تم تأكيد الطلب'), findsWidgets);
  });
}
