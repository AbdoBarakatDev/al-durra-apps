import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/mock_catalog.dart';

class OrderConfirmationScreen extends StatefulWidget {
  const OrderConfirmationScreen({
    super.key,
    required this.orderId,
    required this.total,
    required this.isPickup,
    this.branchName,
  });

  final String orderId;
  final double total;
  final bool isPickup;
  final String? branchName;

  @override
  State<OrderConfirmationScreen> createState() =>
      _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends State<OrderConfirmationScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scale = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(strings.t('orderConfirmed')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: <Widget>[
          const SizedBox(height: 8),
          Center(
            child: ScaleTransition(
              scale: _scale,
              child: Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: AlDurraColors.lightSuccess.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check_rounded,
                  size: 62,
                  color: AlDurraColors.lightSuccess,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            strings.t('orderConfirmed'),
            textAlign: TextAlign.center,
            style: theme.textTheme.displaySmall,
          ),
          const SizedBox(height: 8),
          Text(
            strings.t('thankYou'),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.65),
            ),
          ),
          const SizedBox(height: 24),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
            ),
            child: Column(
              children: <Widget>[
                _DetailRow(
                  label: strings.t('orderNumber'),
                  value: widget.orderId,
                ),
                const Divider(height: 22),
                _DetailRow(
                  label: strings.t('total'),
                  value: formatEgp(widget.total),
                  highlight: true,
                ),
                const Divider(height: 22),
                _DetailRow(
                  label: widget.isPickup
                      ? strings.t('pickup')
                      : strings.t('estimatedDelivery'),
                  value: widget.isPickup
                      ? (widget.branchName ?? strings.t('pickup'))
                      : strings.t('deliveryWindow'),
                ),
                if (widget.isPickup) ...<Widget>[
                  const Divider(height: 22),
                  _DetailRow(
                    label: strings.t('openingHours'),
                    value: strings.t('workingHours'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(strings.t('trackingTimeline'),
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          _TimelineStep(
            label: strings.t('processing'),
            done: true,
            isLast: false,
          ),
          _TimelineStep(
            label: strings.t('shipped'),
            done: false,
            isLast: false,
          ),
          _TimelineStep(
            label: strings.t('delivered'),
            done: false,
            isLast: true,
          ),
          const SizedBox(height: 20),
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
                    '${strings.t('hotline')}: $kHotline',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                Icon(Icons.phone, size: 18, color: scheme.primary),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            strings.t('orderPlacedNote'),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
            icon: const Icon(Icons.storefront),
            label: Text(strings.t('continueShopping')),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.label,
    required this.value,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Row(
      children: <Widget>[
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: theme.textTheme.titleSmall?.copyWith(
              color: highlight ? scheme.primary : scheme.onSurface,
            ),
          ),
        ),
      ],
    );
  }
}

class _TimelineStep extends StatelessWidget {
  const _TimelineStep({
    required this.label,
    required this.done,
    required this.isLast,
  });

  final String label;
  final bool done;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = done ? scheme.primary : scheme.outline;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 16,
                height: 16,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? scheme.primary : Colors.transparent,
                  border: Border.all(color: color, width: 2),
                ),
                child: done
                    ? Icon(Icons.check, size: 10, color: scheme.onPrimary)
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: color.withValues(alpha: 0.4),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 20),
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: done
                        ? scheme.onSurface
                        : scheme.onSurface.withValues(alpha: 0.5),
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
