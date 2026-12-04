import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/driver_controller.dart';
import '../data/mock_delivery.dart';
import 'pickup_screen.dart';

/// Available delivery assignments.
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final driver = DriverScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final orders = driver.availableOrders;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Text(
                strings.t('availableOrders'),
                style: theme.textTheme.headlineMedium,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${orders.length}',
                style: theme.textTheme.labelLarge?.copyWith(
                  color: scheme.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          driver.isOnline ? strings.t('onlineHint') : strings.t('offlineHint'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        if (driver.hasActiveOrder) ...<Widget>[
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: <Widget>[
                Icon(Icons.info_outline, size: 18, color: scheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    strings.t('activeOrderHint'),
                    style: theme.textTheme.bodySmall,
                  ),
                ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 16),
        if (orders.isEmpty)
          _EmptyOrders(strings: strings)
        else
          for (final order in orders) ...<Widget>[
            _OrderOfferCard(
              order: order,
              enabled: !driver.hasActiveOrder,
              onAccept: () {
                driver.accept(order);
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => const PickupScreen(),
                  ),
                );
              },
              onPass: () => driver.pass(order),
            ),
            const SizedBox(height: 12),
          ],
      ],
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders({required this.strings});

  final DemoStrings strings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: 60),
      child: Column(
        children: <Widget>[
          Icon(
            Icons.inbox_outlined,
            size: 64,
            color: scheme.onSurface.withValues(alpha: 0.25),
          ),
          const SizedBox(height: 14),
          Text(
            strings.t('noAvailableOrders'),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderOfferCard extends StatelessWidget {
  const _OrderOfferCard({
    required this.order,
    required this.enabled,
    required this.onAccept,
    required this.onPass,
  });

  final DeliveryOrder order;
  final bool enabled;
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
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                '${strings.t('orderId')} ${order.id}',
                style: theme.textTheme.titleSmall,
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: scheme.primaryContainer,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  formatEgp(order.fee),
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: scheme.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _AddressLine(
            icon: Icons.storefront,
            title: strings.t('pickupFrom'),
            value: order.pickup(strings),
          ),
          const SizedBox(height: 8),
          _AddressLine(
            icon: Icons.location_on_outlined,
            title: strings.t('deliverTo'),
            value: order.drop(strings),
          ),
          const SizedBox(height: 10),
          Row(
            children: <Widget>[
              Icon(Icons.route, size: 16, color: scheme.primary),
              const SizedBox(width: 4),
              Text('${order.distanceKm} km',
                  style: theme.textTheme.bodySmall),
              const SizedBox(width: 16),
              Icon(Icons.inventory_2_outlined,
                  size: 16, color: scheme.primary),
              const SizedBox(width: 4),
              Text(
                '${order.itemCount} ${strings.t('items')}',
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: onPass,
                  child: Text(strings.t('rejectOrder')),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton(
                  onPressed: enabled ? onAccept : null,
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

class _AddressLine extends StatelessWidget {
  const _AddressLine({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(icon, size: 16, color: scheme.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                style: theme.textTheme.bodySmall?.copyWith(
                  fontSize: 10,
                  color: scheme.onSurface.withValues(alpha: 0.55),
                ),
              ),
              Text(
                value,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodyMedium?.copyWith(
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
