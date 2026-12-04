import 'package:flutter/material.dart';

import 'mock_delivery.dart';

/// Holds the driver's mock shift: availability, active trip and earnings.
class DriverController extends ChangeNotifier {
  DriverController() {
    reset();
  }

  bool _online = true;
  DeliveryOrder? _active;
  late List<DeliveryOrder> _available;
  late List<CompletedDelivery> _completed;

  bool get isOnline => _online;
  DeliveryOrder? get activeOrder => _active;
  List<DeliveryOrder> get availableOrders =>
      List<DeliveryOrder>.unmodifiable(_available);
  List<CompletedDelivery> get completedToday =>
      List<CompletedDelivery>.unmodifiable(_completed);
  bool get hasActiveOrder => _active != null;

  DeliveryOrder? get incomingOrder =>
      _available.isEmpty ? null : _available.first;

  double get deliveryFees =>
      _completed.fold<double>(0, (sum, trip) => sum + trip.amount);

  double get todayEarnings => kBaseEarnings + deliveryFees;

  double get basePay => todayEarnings - deliveryFees;

  int get totalDeliveries => kBaseDeliveries + _completed.length;

  void reset() {
    _online = true;
    _active = null;
    _available = buildAvailableOrders();
    _completed = List<CompletedDelivery>.of(kCompletedToday);
    notifyListeners();
  }

  void toggleOnline() {
    _online = !_online;
    notifyListeners();
  }

  void accept(DeliveryOrder order) {
    if (_active != null) return;
    _available.removeWhere((item) => item.id == order.id);
    order.stage = DeliveryStage.assigned;
    _active = order;
    notifyListeners();
  }

  void pass(DeliveryOrder order) {
    _available.removeWhere((item) => item.id == order.id);
    notifyListeners();
  }

  void confirmPickup() {
    final order = _active;
    if (order == null) return;
    order.stage = DeliveryStage.onTheWay;
    notifyListeners();
  }

  void completeDelivery() {
    final order = _active;
    if (order == null) return;
    order.stage = DeliveryStage.delivered;
    _completed = <CompletedDelivery>[
      CompletedDelivery(
        id: order.id,
        customerEn: order.customerEn,
        customerAr: order.customerAr,
        timeEn: 'Now',
        timeAr: 'الآن',
        amount: order.fee,
      ),
      ..._completed,
    ];
    _active = null;
    notifyListeners();
  }
}

/// Exposes the [DriverController] to the widget tree.
class DriverScope extends InheritedNotifier<DriverController> {
  const DriverScope({
    super.key,
    required DriverController controller,
    required super.child,
  }) : super(notifier: controller);

  static DriverController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DriverScope>();
    assert(scope != null, 'DriverScope was not found above this widget.');
    return scope!.notifier!;
  }
}
