import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/cart_controller.dart';
import '../data/mock_catalog.dart';
import 'order_confirmation_screen.dart';

enum _Fulfilment { delivery, pickup }

enum _Payment { cash, card }

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController =
      TextEditingController(text: 'Ahmed Hassan');
  final TextEditingController _phoneController =
      TextEditingController(text: '0100 123 4567');
  final TextEditingController _addressController =
      TextEditingController(text: '14 El Nasr St., Heliopolis, Cairo');
  final TextEditingController _notesController = TextEditingController();

  _Fulfilment _fulfilment = _Fulfilment.delivery;
  _Payment _payment = _Payment.cash;
  int _branchIndex = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _placeOrder() {
    final strings = DemoScope.of(context).strings;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final cart = CartScope.of(context);
    final isPickup = _fulfilment == _Fulfilment.pickup;
    final total = isPickup ? cart.subtotal : cart.total;
    final branch = isPickup ? kBranches[_branchIndex] : null;

    if (cart.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(strings.t('emptyCart'))),
      );
      return;
    }

    final orderId = 'AD-${10000 + DateTime.now().millisecondsSinceEpoch % 89999}';
    cart.clear();

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => OrderConfirmationScreen(
          orderId: orderId,
          total: total,
          isPickup: isPickup,
          branchName: branch?.name(strings),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isPickup = _fulfilment == _Fulfilment.pickup;
    final total = isPickup ? cart.subtotal : cart.total;

    return Scaffold(
      appBar: AppBar(title: Text(strings.t('checkout'))),
      body: cart.isEmpty
          ? Center(child: Text(strings.t('emptyCart')))
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                children: <Widget>[
                  _SectionCard(
                    title: strings.t('contactInfo'),
                    icon: Icons.person_outline,
                    child: Column(
                      children: <Widget>[
                        TextFormField(
                          controller: _nameController,
                          textInputAction: TextInputAction.next,
                          decoration: InputDecoration(
                            labelText: strings.t('fullName'),
                            prefixIcon: const Icon(Icons.person_outline),
                          ),
                          validator: (value) => (value == null || value.trim().isEmpty)
                              ? strings.t('requiredField')
                              : null,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[0-9+\s-]'),
                            ),
                          ],
                          decoration: InputDecoration(
                            labelText: strings.t('phone'),
                            prefixIcon: const Icon(Icons.phone_outlined),
                          ),
                          validator: (value) {
                            final digits =
                                (value ?? '').replaceAll(RegExp(r'\D'), '');
                            if (digits.length < 8) {
                              return strings.t('invalidPhone');
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _SectionCard(
                    title: strings.t('chooseDelivery'),
                    icon: Icons.local_shipping_outlined,
                    child: Column(
                      children: <Widget>[
                        SegmentedButton<_Fulfilment>(
                          segments: <ButtonSegment<_Fulfilment>>[
                            ButtonSegment<_Fulfilment>(
                              value: _Fulfilment.delivery,
                              icon: const Icon(Icons.home_outlined, size: 18),
                              label: Text(strings.t('delivery')),
                            ),
                            ButtonSegment<_Fulfilment>(
                              value: _Fulfilment.pickup,
                              icon: const Icon(Icons.storefront, size: 18),
                              label: Text(strings.t('pickup')),
                            ),
                          ],
                          selected: <_Fulfilment>{_fulfilment},
                          onSelectionChanged: (selection) {
                            setState(() => _fulfilment = selection.first);
                          },
                        ),
                        const SizedBox(height: 14),
                        if (!isPickup)
                          TextFormField(
                            controller: _addressController,
                            maxLines: 2,
                            decoration: InputDecoration(
                              labelText: strings.t('address'),
                              hintText: strings.t('deliveryAddressHint'),
                              prefixIcon: const Padding(
                                padding: EdgeInsets.only(bottom: 26),
                                child: Icon(Icons.location_on_outlined),
                              ),
                            ),
                            validator: (value) =>
                                (value == null || value.trim().isEmpty)
                                    ? strings.t('requiredField')
                                    : null,
                          )
                        else
                          Column(
                            children: <Widget>[
                              for (var i = 0; i < kBranches.length; i++)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: _SelectTile(
                                    selected: _branchIndex == i,
                                    title:
                                        '${kBranches[i].name(strings)} · ${strings.t(kBranches[i].cityKey)}',
                                    subtitle: kBranches[i].address(strings),
                                    icon: Icons.storefront,
                                    onTap: () =>
                                        setState(() => _branchIndex = i),
                                  ),
                                ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _SectionCard(
                    title: strings.t('paymentMethod'),
                    icon: Icons.credit_card,
                    child: Column(
                      children: <Widget>[
                        _SelectTile(
                          selected: _payment == _Payment.cash,
                          title: strings.t('cashOnDelivery'),
                          subtitle: strings.t('payment'),
                          icon: Icons.payments_outlined,
                          onTap: () => setState(() => _payment = _Payment.cash),
                        ),
                        const SizedBox(height: 8),
                        _SelectTile(
                          selected: _payment == _Payment.card,
                          title: strings.t('cardPayment'),
                          subtitle: strings.t('cardDemoNote'),
                          icon: Icons.credit_card,
                          onTap: () => setState(() => _payment = _Payment.card),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _SectionCard(
                    title: strings.t('orderSummary'),
                    icon: Icons.receipt_long,
                    child: Column(
                      children: <Widget>[
                        for (final line in cart.lines)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              children: <Widget>[
                                Expanded(
                                  child: Text(
                                    '${line.quantity} × ${line.product.name(strings.isArabic)}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ),
                                Text(
                                  formatEgp(line.lineTotal),
                                  style: theme.textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        const Divider(height: 20),
                        _AmountRow(
                          label: strings.t('subtotal'),
                          value: formatEgp(cart.subtotal),
                        ),
                        const SizedBox(height: 6),
                        _AmountRow(
                          label: strings.t('deliveryFee'),
                          value: isPickup || cart.deliveryFee == 0
                              ? strings.t('free')
                              : formatEgp(cart.deliveryFee),
                          highlight: isPickup || cart.deliveryFee == 0,
                        ),
                        const Divider(height: 20),
                        _AmountRow(
                          label: strings.t('total'),
                          value: formatEgp(total),
                          bold: true,
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _notesController,
                          maxLines: 2,
                          decoration: InputDecoration(
                            labelText:
                                '${strings.t('notes')} (${strings.t('optional')})',
                            prefixIcon: const Icon(Icons.notes),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: <Widget>[
                      Icon(Icons.lock_outline,
                          size: 14, color: scheme.primary),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          strings.t('demoData'),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: FilledButton(
                onPressed: _placeOrder,
                child: Text(
                  '${strings.t('placeOrder')} · ${formatEgp(total)}',
                ),
              ),
            ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  final String title;
  final IconData icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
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
              Text(title, style: theme.textTheme.titleMedium),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _AmountRow extends StatelessWidget {
  const _AmountRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.highlight = false,
  });

  final String label;
  final String value;
  final bool bold;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final style = bold
        ? theme.textTheme.titleSmall
        : theme.textTheme.bodySmall;

    return Row(
      children: <Widget>[
        Text(
          label,
          style: style?.copyWith(
            color: scheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: style?.copyWith(
            color: highlight || bold ? scheme.primary : scheme.onSurface,
            fontWeight: highlight || bold ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

/// Custom radio-style option tile (avoids deprecated RadioListTile APIs).
class _SelectTile extends StatelessWidget {
  const _SelectTile({
    required this.selected,
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
  });

  final bool selected;
  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected
              ? scheme.primaryContainer
              : scheme.surfaceContainerHighest.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? scheme.primary : scheme.outline,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: <Widget>[
            Icon(
              selected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: selected ? scheme.primary : scheme.outline,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(title, style: theme.textTheme.titleSmall),
                  if (subtitle != null) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(icon, size: 20, color: scheme.primary),
          ],
        ),
      ),
    );
  }
}
