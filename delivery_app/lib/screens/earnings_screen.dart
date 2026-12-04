import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/driver_controller.dart';

/// Driver earnings summary and completed-trip list.
class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final driver = DriverScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final trips = driver.completedToday;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
      children: <Widget>[
        Text(strings.t('earnings'), style: theme.textTheme.headlineMedium),
        const SizedBox(height: 4),
        Text(
          strings.t('weekEarnings'),
          style: theme.textTheme.bodySmall?.copyWith(
            color: scheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: AlignmentDirectional.topStart,
              end: AlignmentDirectional.bottomEnd,
              colors: <Color>[
                scheme.primary,
                AlDurraColors.brandGold.withValues(alpha: 0.72),
              ],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Icon(Icons.account_balance_wallet_outlined,
                      color: scheme.onPrimary.withValues(alpha: 0.9)),
                  const SizedBox(width: 8),
                  Text(
                    strings.t('todayEarnings'),
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: scheme.onPrimary.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                formatEgp(driver.todayEarnings),
                style: theme.textTheme.displayMedium?.copyWith(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _HeroStat(
                      label: strings.t('weekEarnings'),
                      value: formatEgp(7480),
                    ),
                  ),
                  Container(
                    width: 1,
                    height: 34,
                    color: scheme.onPrimary.withValues(alpha: 0.25),
                  ),
                  Expanded(
                    child: _HeroStat(
                      label: strings.t('payout'),
                      value: strings.t('payoutValue'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: <Widget>[
            _Metric(
              value: '${driver.totalDeliveries}',
              label: strings.t('totalDeliveries'),
              icon: Icons.local_shipping_outlined,
            ),
            const SizedBox(width: 10),
            _Metric(
              value: strings.t('acceptanceValue'),
              label: strings.t('acceptance'),
              icon: Icons.thumb_up_alt_outlined,
            ),
            const SizedBox(width: 10),
            _Metric(
              value: strings.t('onTimeValue'),
              label: strings.t('onTime'),
              icon: Icons.timer_outlined,
            ),
          ],
        ),
        const SizedBox(height: 22),
        Text(strings.t('earningsBreakdown'),
            style: theme.textTheme.titleMedium),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
          ),
          child: Column(
            children: <Widget>[
              _Line(
                label: strings.t('basePay'),
                value: formatEgp(driver.basePay),
              ),
              const SizedBox(height: 8),
              _Line(
                label: strings.t('deliveryFees'),
                value: formatEgp(driver.deliveryFees),
              ),
              const Divider(height: 22),
              _Line(
                label: strings.t('total'),
                value: formatEgp(driver.todayEarnings),
                bold: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        Text(strings.t('recentDeliveries'),
            style: theme.textTheme.titleMedium),
        const SizedBox(height: 10),
        if (trips.isEmpty)
          Text(
            strings.t('noDeliveries'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.6),
            ),
          )
        else
          for (final trip in trips)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(14),
                border:
                    Border.all(color: scheme.outline.withValues(alpha: 0.5)),
              ),
              child: Row(
                children: <Widget>[
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AlDurraColors.lightSuccess.withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 20,
                      color: AlDurraColors.lightSuccess,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          trip.customer(strings),
                          style: theme.textTheme.titleSmall,
                        ),
                        Text(
                          '${strings.t('orderId')} ${trip.id} · ${trip.time(strings)}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.55),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    '+${formatEgp(trip.amount)}',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: AlDurraColors.lightSuccess,
                    ),
                  ),
                ],
              ),
            ),
      ],
    );
  }
}

class _HeroStat extends StatelessWidget {
  const _HeroStat({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final onPrimary = theme.colorScheme.onPrimary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: onPrimary.withValues(alpha: 0.8),
              fontSize: 10,
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              style: theme.textTheme.titleSmall?.copyWith(
                color: onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
        ),
        child: Column(
          children: <Widget>[
            Icon(icon, size: 20, color: scheme.primary),
            const SizedBox(height: 6),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w700,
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
                color: scheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({
    required this.label,
    required this.value,
    this.bold = false,
  });

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final style =
        bold ? theme.textTheme.titleSmall : theme.textTheme.bodySmall;

    return Row(
      children: <Widget>[
        Text(
          label,
          style: style?.copyWith(
            color: scheme.onSurface.withValues(alpha: 0.65),
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: style?.copyWith(
            color: bold ? scheme.primary : scheme.onSurface,
            fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
