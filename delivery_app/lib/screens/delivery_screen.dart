import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/driver_controller.dart';

/// Final leg: enter the customer's code and complete the delivery.
class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final TextEditingController _otpController = TextEditingController();
  String? _error;
  bool _completed = false;

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  void _complete(BuildContext context, DriverController driver) {
    final strings = DemoScope.of(context).strings;
    final order = driver.activeOrder;
    if (order == null) return;

    if (_otpController.text.trim() != order.otp) {
      setState(() => _error = strings.t('otpError'));
      return;
    }

    final fee = order.fee;
    setState(() {
      _error = null;
      _completed = true;
    });
    driver.completeDelivery();

    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        final theme = Theme.of(dialogContext);
        return AlertDialog(
          icon: const Icon(
            Icons.check_circle,
            size: 56,
            color: AlDurraColors.lightSuccess,
          ),
          title: Text(strings.t('deliveryComplete')),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                strings.t('greatJob'),
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              Text(
                formatEgp(fee),
                style: theme.textTheme.displaySmall?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ),
          actions: <Widget>[
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  Navigator.of(context).popUntil((route) => route.isFirst);
                },
                child: Text(strings.t('backToDashboard')),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final driver = DriverScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final order = driver.activeOrder;

    if (order == null) {
      return Scaffold(
        appBar: AppBar(title: Text(strings.t('delivery'))),
        body: Center(child: Text(strings.t('noCurrentOrder'))),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('onTheWay'))),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: scheme.primaryContainer,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: <Widget>[
                Icon(Icons.location_on, size: 42, color: scheme.primary),
                const SizedBox(height: 10),
                Text(
                  order.drop(strings),
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 4),
                Text(
                  '${strings.t('customer')}: ${order.customer(strings)}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.65),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    OutlinedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context)
                          ..hideCurrentSnackBar()
                          ..showSnackBar(
                            SnackBar(content: Text(strings.t('demoAction'))),
                          );
                      },
                      icon: const Icon(Icons.phone, size: 16),
                      label: Text(strings.t('callCustomer')),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(strings.t('trackingTimeline'),
              style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          _DeliveryStep(
            label: strings.t('pickupStep'),
            done: true,
          ),
          _DeliveryStep(
            label: strings.t('onTheWay'),
            done: true,
          ),
          _DeliveryStep(
            label: strings.t('arrived'),
            done: true,
          ),
          _DeliveryStep(
            label: strings.t('delivered'),
            done: _completed,
            isLast: true,
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(18),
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
                    Icon(Icons.password, size: 18, color: scheme.primary),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        strings.t('enterOtp'),
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.displaySmall?.copyWith(
                    letterSpacing: 14,
                  ),
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: strings.t('otpHint'),
                    errorText: _error,
                  ),
                  onChanged: (_) {
                    if (_error != null) setState(() => _error = null);
                  },
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.science_outlined,
                          size: 18, color: scheme.primary),
                      const SizedBox(width: 8),
                      Text(
                        '${strings.t('codeDemo')}: ${order.otp}',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        child: FilledButton.icon(
          onPressed:
              _completed ? null : () => _complete(context, driver),
          icon: const Icon(Icons.check_circle_outline),
          label: Text(strings.t('confirmDelivery')),
        ),
      ),
    );
  }
}

class _DeliveryStep extends StatelessWidget {
  const _DeliveryStep({
    required this.label,
    required this.done,
    this.isLast = false,
  });

  final String label;
  final bool done;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final color = done ? scheme.primary : scheme.outline;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? scheme.primary : Colors.transparent,
                  border: Border.all(color: color, width: 2),
                ),
                child:
                    done ? Icon(Icons.check, size: 11, color: scheme.onPrimary) : null,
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
            padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: done
                    ? scheme.onSurface
                    : scheme.onSurface.withValues(alpha: 0.5),
                fontWeight: done ? FontWeight.w500 : FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
