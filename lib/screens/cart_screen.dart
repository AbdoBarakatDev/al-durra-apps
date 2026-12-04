import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/cart_controller.dart';
import '../data/mock_catalog.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = CartScope.of(context);
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.t('cart')),
        actions: [
          if (!cart.isEmpty)
            IconButton(
              tooltip: strings.t('clearCart'),
              onPressed: () async {
                final confirmed = await showUUXConfirm(
                  context: context,
                  title: strings.t('clearCart'),
                  content: strings.t('emptyCartHint'),
                  confirmText: strings.t('confirm'),
                  cancelText: strings.t('cancel'),
                );
                if (confirmed) cart.clear();
              },
              icon: const Icon(Icons.delete_outline),
            ),
          const SizedBox(width: 8),
        ],
      ),
      body: cart.isEmpty
          ? _EmptyCart(strings: strings)
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              itemCount: cart.lines.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final line = cart.lines[index];
                return _CartLineTile(
                  line: line,
                  strings: strings,
                  onIncrement: () => cart.increment(line.product),
                  onDecrement: () => cart.decrement(line.product),
                  onRemove: () => cart.remove(line.product),
                );
              },
            ),
      bottomNavigationBar: cart.isEmpty
          ? null
          : SafeArea(
              minimum: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: scheme.outline.withValues(alpha: 0.5),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    if (!cart.hasFreeDelivery) ...<Widget>[
                      ClipRRect(
                        borderRadius: BorderRadius.circular(6),
                        child: LinearProgressIndicator(
                          value: (cart.subtotal / kFreeDeliveryThreshold)
                              .clamp(0.0, 1.0),
                          minHeight: 6,
                          backgroundColor:
                              scheme.primary.withValues(alpha: 0.12),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: Text(
                          strings
                              .t('freeDeliveryHint')
                              .replaceFirst(
                                '{amount}',
                                formatEgp(cart.amountToFreeDelivery),
                              ),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.6),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ] else ...<Widget>[
                      Row(
                        children: <Widget>[
                          Icon(Icons.local_shipping,
                              size: 18, color: scheme.primary),
                          const SizedBox(width: 6),
                          Text(
                            strings.t('freeDeliveryReached'),
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                    ],
                    _SummaryRow(
                      label: strings.t('subtotal'),
                      value: formatEgp(cart.subtotal),
                    ),
                    const SizedBox(height: 6),
                    _SummaryRow(
                      label: strings.t('deliveryFee'),
                      value: cart.deliveryFee == 0
                          ? strings.t('free')
                          : formatEgp(cart.deliveryFee),
                      highlight: cart.deliveryFee == 0,
                    ),
                    const Divider(height: 22),
                    _SummaryRow(
                      label: strings.t('total'),
                      value: formatEgp(cart.total),
                      bold: true,
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => const CheckoutScreen(),
                            ),
                          );
                        },
                        child: Text(
                          '${strings.t('checkout')} · ${formatEgp(cart.total)}',
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart({required this.strings});

  final DemoStrings strings;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 54,
                color: scheme.primary,
              ),
            ),
            const SizedBox(height: 24),
            Text(strings.t('emptyCart'), style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(
              strings.t('emptyCartHint'),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => Navigator.of(context).maybePop(),
              icon: const Icon(Icons.storefront),
              label: Text(strings.t('browseProducts')),
            ),
          ],
        ),
      ),
    );
  }
}

class _CartLineTile extends StatelessWidget {
  const _CartLineTile({
    required this.line,
    required this.strings,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  final CartLine line;
  final DemoStrings strings;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final product = line.product;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: scheme.outline.withValues(alpha: 0.5)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 78,
            height: 78,
            decoration: BoxDecoration(
              color: product.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(product.icon, size: 36, color: product.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        product.name(strings.isArabic),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall,
                      ),
                    ),
                    InkResponse(
                      onTap: onRemove,
                      radius: 18,
                      child: Icon(
                        Icons.close,
                        size: 18,
                        color: scheme.onSurface.withValues(alpha: 0.4),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  product.brand,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.55),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: <Widget>[
                    Text(
                      formatEgp(line.lineTotal),
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: scheme.primary,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: 34,
                      decoration: BoxDecoration(
                        color: scheme.primaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed: onDecrement,
                            iconSize: 16,
                            icon: const Icon(Icons.remove),
                          ),
                          Text(
                            '${line.quantity}',
                            style: theme.textTheme.labelLarge,
                          ),
                          IconButton(
                            visualDensity: VisualDensity.compact,
                            onPressed: onIncrement,
                            iconSize: 16,
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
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
        ? theme.textTheme.titleMedium
        : theme.textTheme.bodyMedium;

    return Row(
      children: <Widget>[
        Text(
          label,
          style: style?.copyWith(
            color: bold ? scheme.onSurface : scheme.onSurface.withValues(alpha: 0.65),
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: style?.copyWith(
            color: highlight ? scheme.primary : scheme.onSurface,
            fontWeight: bold || highlight ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
