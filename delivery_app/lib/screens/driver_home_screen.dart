import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/driver_controller.dart';
import '../data/mock_delivery.dart';
import 'delivery_screen.dart';
import 'earnings_screen.dart';
import 'orders_screen.dart';
import 'pickup_screen.dart';
import 'support_screen.dart';

/// Driver shell: dashboard, available orders, earnings and support.
class DriverHomeScreen extends StatefulWidget {
  const DriverHomeScreen({super.key});

  @override
  State<DriverHomeScreen> createState() => _DriverHomeScreenState();
}

class _DriverHomeScreenState extends State<DriverHomeScreen> {
  int _tabIndex = 0;

  void _openPickup(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const PickupScreen()),
    );
  }

  void _openDelivery(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const DeliveryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final driver = DriverScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 20,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              strings.t('driverAppName'),
              style: theme.textTheme.titleLarge?.copyWith(
                color: scheme.primary,
              ),
            ),
            Text(
              strings.t('driverGreeting'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.55),
              ),
            ),
          ],
        ),
        actions: <Widget>[
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: driver.toggleOnline,
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: driver.isOnline
                    ? AlDurraColors.lightSuccess.withValues(alpha: 0.14)
                    : scheme.error.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: <Widget>[
                  Icon(
                    Icons.circle,
                    size: 9,
                    color: driver.isOnline
                        ? AlDurraColors.lightSuccess
                        : scheme.error,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    driver.isOnline
                        ? strings.t('online')
                        : strings.t('offline'),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: driver.isOnline
                          ? AlDurraColors.lightSuccess
                          : scheme.error,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: IndexedStack(
        index: _tabIndex,
        children: <Widget>[
          _DashboardTab(
            onPickup: () => _openPickup(context),
            onDelivery: () => _openDelivery(context),
            onSeeOrders: () => setState(() => _tabIndex = 1),
          ),
          const OrdersScreen(),
          const EarningsScreen(),
          const SupportScreen(),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tabIndex,
        onTap: (index) => setState(() => _tabIndex = index),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: const Icon(Icons.dashboard_outlined),
            activeIcon: const Icon(Icons.dashboard),
            label: strings.t('dashboard'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.shopping_basket_outlined),
            activeIcon: const Icon(Icons.shopping_basket),
            label: strings.t('orders'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            activeIcon: const Icon(Icons.account_balance_wallet),
            label: strings.t('earnings'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.support_agent_outlined),
            activeIcon: const Icon(Icons.support_agent),
            label: strings.t('support'),
          ),
        ],
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  const _DashboardTab({
    required this.onPickup,
    required this.onDelivery,
    required this.onSeeOrders,
  });

  final VoidCallback onPickup;
  final VoidCallback onDelivery;
  final VoidCallback onSeeOrders;

  @override
  Widget build(BuildContext context) {
    final driver = DriverScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final active = driver.activeOrder;
    final incoming = driver.incomingOrder;

    return RefreshIndicator(
      onRefresh: () async => driver.reset(),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: <Widget>[
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: driver.isOnline
                  ? scheme.primaryContainer
                  : scheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: driver.isOnline
                    ? scheme.primary.withValues(alpha: 0.4)
                    : scheme.outline,
              ),
            ),
            child: Row(
              children: <Widget>[
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: driver.isOnline
                        ? scheme.primary
                        : scheme.outline.withValues(alpha: 0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    driver.isOnline ? Icons.bolt : Icons.power_settings_new,
                    color: driver.isOnline ? scheme.onPrimary : scheme.onSurface,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        driver.isOnline
                            ? strings.t('goOnlineToggle')
                            : strings.t('goOfflineToggle'),
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        driver.isOnline
                            ? strings.t('onlineHint')
                            : strings.t('offlineHint'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: driver.isOnline,
                  onChanged: (_) {
                    driver.toggleOnline();
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(strings.t('onlineStatusChanged')),
                        ),
                      );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: <Widget>[
              _DriverStat(
                icon: Icons.payments_outlined,
                value: formatEgp(driver.todayEarnings),
                label: strings.t('todayEarnings'),
                highlight: true,
              ),
              const SizedBox(width: 10),
              _DriverStat(
                icon: Icons.local_shipping_outlined,
                value: '${driver.totalDeliveries}',
                label: strings.t('totalDeliveries'),
              ),
              const SizedBox(width: 10),
              _DriverStat(
                icon: Icons.star_rounded,
                value: '4.9',
                label: strings.t('rating'),
              ),
            ],
          ),
          const SizedBox(height: 22),
          if (active != null) ...<Widget>[
            Text(strings.t('currentOrder'), style: theme.textTheme.titleMedium),
            const SizedBox(height: 10),
            _ActiveOrderCard(
              order: active,
              onContinue:
                  active.stage == DeliveryStage.assigned ? onPickup : onDelivery,
              onOpen: active.stage == DeliveryStage.assigned
                  ? onPickup
                  : onDelivery,
            ),
          ] else if (driver.isOnline && incoming != null) ...<Widget>[
            Row(
              children: <Widget>[
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AlDurraColors.lightSuccess,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  strings.t('newOrderAlert'),
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 10),
            _IncomingOrderCard(
              order: incoming,
              onAccept: () {
                driver.accept(incoming);
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(content: Text(strings.t('orderAccepted'))),
                  );
                onPickup();
              },
              onPass: () => driver.pass(incoming),
            ),
          ] else ...<Widget>[
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(18),
                border:
                    Border.all(color: scheme.outline.withValues(alpha: 0.5)),
              ),
              child: Column(
                children: <Widget>[
                  Icon(
                    driver.isOnline
                        ? Icons.check_circle_outline
                        : Icons.power_settings_new,
                    size: 44,
                    color: scheme.primary,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    driver.isOnline
                        ? strings.t('noCurrentOrder')
                        : strings.t('goOfflineToggle'),
                    style: theme.textTheme.titleSmall,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    driver.isOnline
                        ? strings.t('noCurrentOrderHint')
                        : strings.t('offlineHint'),
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 22),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  strings.t('availableOrders'),
                  style: theme.textTheme.titleMedium,
                ),
              ),
              TextButton(
                onPressed: onSeeOrders,
                child: Text(strings.t('seeAll')),
              ),
            ],
          ),
          const SizedBox(height: 4),
          if (driver.availableOrders.isEmpty)
            Text(
              strings.t('noAvailableOrders'),
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.6),
              ),
            )
          else
            for (final order in driver.availableOrders.take(2))
              _MiniOrderCard(order: order, onTap: onSeeOrders),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: <Widget>[
                Icon(Icons.support_agent, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    strings.t('emergency'),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverStat extends StatelessWidget {
  const _DriverStat({
    required this.icon,
    required this.value,
    required this.label,
    this.highlight = false,
  });

  final IconData icon;
  final String value;
  final String label;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: highlight ? scheme.primary : scheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: highlight
              ? null
              : Border.all(color: scheme.outline.withValues(alpha: 0.5)),
        ),
        child: Column(
          children: <Widget>[
            Icon(
              icon,
              size: 20,
              color: highlight ? scheme.onPrimary : scheme.primary,
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: theme.textTheme.titleSmall?.copyWith(
                  color: highlight ? scheme.onPrimary : scheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 10,
                color: highlight
                    ? scheme.onPrimary.withValues(alpha: 0.85)
                    : scheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActiveOrderCard extends StatelessWidget {
  const _ActiveOrderCard({
    required this.order,
    required this.onContinue,
    required this.onOpen,
  });

  final DeliveryOrder order;
  final VoidCallback onContinue;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final strings = DemoScope.of(context).strings;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.primary, width: 1.4),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${strings.t('orderId')} ${order.id}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  order.stage == DeliveryStage.assigned
                      ? strings.t('pickupStep')
                      : strings.t('onTheWay'),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _RouteRow(
            icon: Icons.storefront,
            label: strings.t('pickupFrom'),
            value: order.pickup(strings),
          ),
          const SizedBox(height: 8),
          _RouteRow(
            icon: Icons.location_on_outlined,
            label: strings.t('deliverTo'),
            value: order.drop(strings),
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Icon(Icons.route, size: 16, color: scheme.primary),
              const SizedBox(width: 4),
              Text(
                '${order.distanceKm} km',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(width: 16),
              Icon(Icons.payments_outlined, size: 16, color: scheme.primary),
              const SizedBox(width: 4),
              Text(
                formatEgp(order.fee),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(content: Text(strings.t('demoAction'))),
                      );
                  },
                  child: Text(strings.t('callCustomer')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: onContinue,
                  child: Text(
                    order.stage == DeliveryStage.assigned
                        ? strings.t('confirmPickup')
                        : strings.t('confirmDelivery'),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _IncomingOrderCard extends StatelessWidget {
  const _IncomingOrderCard({
    required this.order,
    required this.onAccept,
    required this.onPass,
  });

  final DeliveryOrder order;
  final VoidCallback onAccept;
  final VoidCallback onPass;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final strings = DemoScope.of(context).strings;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: <Color>[
            scheme.primary,
            AlDurraColors.brandGold.withValues(alpha: 0.75),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  '${strings.t('orderId')} ${order.id}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.onPrimary,
                  ),
                ),
              ),
              Text(
                formatEgp(order.fee),
                style: theme.textTheme.titleMedium?.copyWith(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _RouteRow(
            icon: Icons.storefront,
            label: strings.t('pickupFrom'),
            value: order.pickup(strings),
            light: true,
          ),
          const SizedBox(height: 6),
          _RouteRow(
            icon: Icons.location_on_outlined,
            label: strings.t('deliverTo'),
            value: order.drop(strings),
            light: true,
          ),
          const SizedBox(height: 6),
          Row(
            children: <Widget>[
              Icon(Icons.route,
                  size: 15, color: scheme.onPrimary.withValues(alpha: 0.85)),
              const SizedBox(width: 4),
              Text(
                '${order.distanceKm} km · ${order.itemCount} ${strings.t('items')}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.85),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: onPass,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: scheme.onPrimary,
                    side: BorderSide(
                      color: scheme.onPrimary.withValues(alpha: 0.7),
                    ),
                  ),
                  child: Text(strings.t('rejectOrder')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: onAccept,
                  style: FilledButton.styleFrom(
                    backgroundColor: scheme.onPrimary,
                    foregroundColor: scheme.primary,
                  ),
                  child: Text(strings.t('acceptOrder')),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _RouteRow extends StatelessWidget {
  const _RouteRow({
    required this.icon,
    required this.label,
    required this.value,
    this.light = false,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = light
        ? scheme.onPrimary.withValues(alpha: 0.9)
        : scheme.onSurface.withValues(alpha: 0.7);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: color,
                ),
              ),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: light ? scheme.onPrimary : scheme.onSurface,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _MiniOrderCard extends StatelessWidget {
  const _MiniOrderCard({required this.order, required this.onTap});

  final DeliveryOrder order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final strings = DemoScope.of(context).strings;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border:
                  Border.all(color: scheme.outline.withValues(alpha: 0.5)),
            ),
            child: Row(
              children: <Widget>[
                Icon(Icons.local_shipping_outlined, color: scheme.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '${strings.t('orderId')} ${order.id}',
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(
                        '${order.pickup(strings)} → ${order.drop(strings)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  formatEgp(order.fee),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
