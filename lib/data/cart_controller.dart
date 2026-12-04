import 'package:flutter/material.dart';

import 'mock_catalog.dart';

class CartLine {
  CartLine({required this.product, this.quantity = 1});

  final Product product;
  int quantity;

  double get lineTotal => product.price * quantity;
}

/// Local, in-memory cart. No backend, no payments — everything is mock data.
class CartController extends ChangeNotifier {
  final List<CartLine> _lines = <CartLine>[];

  List<CartLine> get lines => List<CartLine>.unmodifiable(_lines);

  bool get isEmpty => _lines.isEmpty;

  int get itemCount =>
      _lines.fold<int>(0, (total, line) => total + line.quantity);

  double get subtotal =>
      _lines.fold<double>(0, (total, line) => total + line.lineTotal);

  double get deliveryFee {
    if (_lines.isEmpty) return 0;
    return subtotal >= kFreeDeliveryThreshold ? 0 : kDeliveryFee;
  }

  double get total => subtotal + deliveryFee;

  double get amountToFreeDelivery {
    final remaining = kFreeDeliveryThreshold - subtotal;
    return remaining > 0 ? remaining : 0;
  }

  bool get hasFreeDelivery =>
      _lines.isNotEmpty && subtotal >= kFreeDeliveryThreshold;

  void add(Product product, {int quantity = 1}) {
    final existing = _lines.indexWhere((line) => line.product.id == product.id);
    if (existing >= 0) {
      _lines[existing].quantity += quantity;
    } else {
      _lines.add(CartLine(product: product, quantity: quantity));
    }
    notifyListeners();
  }

  void setQuantity(Product product, int quantity) {
    final index = _lines.indexWhere((line) => line.product.id == product.id);
    if (index < 0) return;
    if (quantity <= 0) {
      _lines.removeAt(index);
    } else {
      _lines[index].quantity = quantity;
    }
    notifyListeners();
  }

  void increment(Product product) {
    final index = _lines.indexWhere((line) => line.product.id == product.id);
    if (index < 0) {
      add(product);
      return;
    }
    _lines[index].quantity += 1;
    notifyListeners();
  }

  void decrement(Product product) {
    final index = _lines.indexWhere((line) => line.product.id == product.id);
    if (index < 0) return;
    if (_lines[index].quantity <= 1) {
      _lines.removeAt(index);
    } else {
      _lines[index].quantity -= 1;
    }
    notifyListeners();
  }

  void remove(Product product) {
    _lines.removeWhere((line) => line.product.id == product.id);
    notifyListeners();
  }

  void clear() {
    if (_lines.isEmpty) return;
    _lines.clear();
    notifyListeners();
  }
}

/// Makes the cart available to the widget tree.
class CartScope extends InheritedNotifier<CartController> {
  const CartScope({
    super.key,
    required CartController controller,
    required super.child,
  }) : super(notifier: controller);

  static CartController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<CartScope>();
    assert(scope != null, 'CartScope was not found above this widget.');
    return scope!.notifier!;
  }
}
