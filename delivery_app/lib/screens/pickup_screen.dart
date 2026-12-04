import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/driver_controller.dart';
import 'delivery_screen.dart';

/// Pickup step: shows the branch, customer and route before confirming pickup.
class PickupScreen extends StatelessWidget {
  const PickupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final driver = DriverScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final order = driver.activeOrder;

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.t('pickup'))),
        body: Center(child: Text(strings.t('noCurrentOrder'))),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('pickup'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: <Widget>[
                Icon(Icons.inventory_2_outlined, color: scheme.primary),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        '${strings.t('orderId')} ${order.id}',
                        style: theme.textTheme.titleSmall,
                      ),
                      Text(
                        '${order.itemCount} ${strings.t('items')} · ${order.distanceKm} km',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.65),
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  formatEgp(order.fee),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: scheme.primary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: <Color>[
                  scheme.primaryContainer,
                  scheme.primary.withValues(alpha: 0.18),
                ],
              ),
            ),
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: CustomPaint(painter: _MapGridPainter(scheme)),
                ),
                Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      Icon(Icons.storefront,
                          size: 34, color: scheme.primary),
                      const SizedBox(height: 6),
                      Text(
                        order.pickup(strings),
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleSmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        strings.t('pickupFrom'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
                PositionedDirectional(
                  top: 10,
                  end: 10,
                  child: FilledButton.tonalIcon(
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(content: Text(strings.t('demoAction'))),
                        );
                    },
                    icon: const Icon(Icons.navigation_outlined, size: 16),
                    label: Text(strings.t('navigate')),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _InfoCard(
            title: strings.t('pickupFrom'),
            icon: Icons.storefront,
            children: <Widget>[
              Text(order.pickup(strings), style: theme.textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text(
                '${strings.t('openingHours')}: ${strings.t('workingHours')}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _InfoCard(
            title: strings.t('customer'),
            icon: Icons.person_outline,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          order.customer(strings),
                          style: theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 2),
                        Directionality(
                          textDirection: TextDirection.ltr,
                          child: Text(
                            order.phone,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    tooltip: strings.t('callCustomer'),
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          SnackBar(content: Text(strings.t('demoAction'))),
                        );
                    },
                    icon: const Icon(Icons.phone),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 12),
          _InfoCard(
            title: strings.t('deliverTo'),
            icon: Icons.location_on_outlined,
            children: <Widget>[
              Text(order.drop(strings), style: theme.textTheme.bodyMedium),
              const SizedBox(height: 6),
              Text(
                '${order.distanceKm} km · ${formatEgp(order.fee)}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: scheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _StepRow(
            label: strings.t('pickupStep'),
            state: _StepState.active,
          ),
          _StepRow(
            label: strings.t('onTheWay'),
            state: _StepState.pending,
          ),
          _StepRow(
            label: strings.t('delivered'),
            state: _StepState.pending,
            isLast: true,
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: FilledButton.icon(
          onPressed: () {
            driver.confirmPickup();
            Navigator.of(context).pushReplacement(
              MaterialPageRoute<void>(builder: (_) => const DeliveryScreen()),
            );
          },
          icon: const Icon(Icons.check_circle_outline),
          label: Text(strings.t('confirmPickup')),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Icon(icon, size: 18, color: scheme.primary),
              const SizedBox(width: 8),
              Text(title, style: theme.textTheme.titleSmall),
            ],
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

enum _StepState { done, active, pending }

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.label,
    required this.state,
    this.isLast = false,
  });

  final String label;
  final _StepState state;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final color = state == _StepState.pending ? scheme.outline : scheme.primary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: state == _StepState.done
                      ? scheme.primary
                      : Colors.transparent,
                  border: Border.all(color: color, width: 2),
                ),
                child: state == _StepState.done
                    ? Icon(Icons.check, size: 13, color: scheme.onPrimary)
                    : state == _StepState.active
                        ? Center(
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: scheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          )
                        : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: color.withValues(alpha: 0.35),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 18, top: 2),
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: state == _StepState.pending
                    ? scheme.onSurface.withValues(alpha: 0.5)
                    : scheme.onSurface,
                fontWeight: state == _StepState.active
                    ? FontWeight.w600
                    : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  const _MapGridPainter(this.scheme);

  final ColorScheme scheme;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = scheme.primary.withValues(alpha: 0.10)
      ..strokeWidth = 1;
    const gap = 28.0;
    for (var x = 0.0; x < size.width; x += gap) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += gap) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MapGridPainter oldDelegate) =>
      oldDelegate.scheme != scheme;
}
