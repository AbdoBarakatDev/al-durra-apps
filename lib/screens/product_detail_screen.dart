import 'package:flutter/material.dart';
import 'package:shared_al_durra/shared_al_durra.dart';

import '../data/cart_controller.dart';
import '../data/mock_catalog.dart';
import 'cart_screen.dart';
import 'checkout_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final Product product;

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;

  Product get product => widget.product;

  void _addToCart({bool goToCheckout = false}) {
    final strings = DemoScope.of(context).strings;
    CartScope.of(context).add(product, quantity: _quantity);
    if (goToCheckout) {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const CheckoutScreen()),
      );
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(strings.t('addedToCart')),
          action: SnackBarAction(
            label: strings.t('viewCart'),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CartScreen()),
              );
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final strings = DemoScope.of(context).strings;
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final cart = CartScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.t('orderDetails')),
        actions: [
          IconButton(
            tooltip: strings.t('cart'),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(builder: (_) => const CartScreen()),
              );
            },
            icon: Badge.count(
              count: cart.itemCount,
              isLabelVisible: cart.itemCount > 0,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Container(
            height: 260,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.topStart,
                end: AlignmentDirectional.bottomEnd,
                colors: <Color>[
                  product.color.withValues(alpha: 0.26),
                  product.color.withValues(alpha: 0.06),
                ],
              ),
            ),
            child: Stack(
              children: <Widget>[
                Center(
                  child: Icon(product.icon, size: 130, color: product.color),
                ),
                if (product.onSale)
                  PositionedDirectional(
                    top: 16,
                    start: 20,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: scheme.error,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '-${product.discountPercent}%',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  product.brand.toUpperCase(),
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: scheme.primary,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(product.name(strings.isArabic),
                    style: theme.textTheme.headlineMedium),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    const Icon(Icons.star_rounded,
                        size: 20, color: Color(0xFFF4B400)),
                    const SizedBox(width: 4),
                    Text('${product.rating}',
                        style: theme.textTheme.titleSmall),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        '(${product.reviews} ${strings.t('reviews')})',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface.withValues(alpha: 0.6),
                        ),
                      ),
                    ),
                    const Spacer(),
                    const Icon(Icons.check_circle,
                        size: 16, color: AlDurraColors.lightSuccess),
                    const SizedBox(width: 4),
                    Text(
                      strings.t('inStock'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: AlDurraColors.lightSuccess,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.end,
                  spacing: 10,
                  runSpacing: 4,
                  children: <Widget>[
                    Text(
                      formatEgp(product.price),
                      style: theme.textTheme.displaySmall?.copyWith(
                        color: scheme.primary,
                      ),
                    ),
                    if (product.onSale)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Text(
                          formatEgp(product.oldPrice!),
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.45),
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(strings.t('description'),
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 8),
                Text(
                  strings
                      .t('productDescription')
                      .replaceFirst('{brand}', product.brand)
                      .replaceFirst(
                          '{category}', product.category.label(strings)),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurface.withValues(alpha: 0.7),
                  ),
                ),
                const SizedBox(height: 20),
                Text(strings.t('specifications'),
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 10),
                _SpecRow(
                  icon: Icons.sell_outlined,
                  label: strings.t('brand'),
                  value: product.brand,
                ),
                _SpecRow(
                  icon: product.category.icon,
                  label: strings.t('categories'),
                  value: product.category.label(strings),
                ),
                _SpecRow(
                  icon: Icons.verified_outlined,
                  label: strings.t('warranty'),
                  value: strings.t('genuine'),
                ),
                _SpecRow(
                  icon: Icons.local_shipping_outlined,
                  label: strings.t('delivery'),
                  value: strings.t('deliveryWindow'),
                ),
                const SizedBox(height: 20),
                Text(strings.t('availableAt'),
                    style: theme.textTheme.titleMedium),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: <Widget>[
                    for (final branch in kBranches)
                      Chip(
                        avatar: Icon(Icons.storefront,
                            size: 16, color: scheme.primary),
                        label: Text(
                          '${branch.name(strings)} · ${strings.t(branch.cityKey)}',
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: <Widget>[
                      Icon(Icons.assignment_return_outlined,
                          color: scheme.primary),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          strings.t('deliveryText'),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurface.withValues(alpha: 0.8),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 120),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(16, 8, 16, 12),
        child: Row(
          children: <Widget>[
            _QuantityStepper(
              quantity: _quantity,
              onIncrement: () => setState(() => _quantity += 1),
              onDecrement: () => setState(() {
                if (_quantity > 1) _quantity -= 1;
              }),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _addToCart(),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Text(strings.t('addToCart')),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton(
                onPressed: () => _addToCart(goToCheckout: true),
                child: Text(strings.t('buyNow')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SpecRow extends StatelessWidget {
  const _SpecRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 18, color: scheme.primary),
          const SizedBox(width: 10),
          Text(
            label,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
          const Spacer(),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantityStepper extends StatelessWidget {
  const _QuantityStepper({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          IconButton(
            onPressed: onDecrement,
            iconSize: 18,
            icon: const Icon(Icons.remove),
          ),
          Text(
            '$quantity',
            style: Theme.of(context)
                .textTheme
                .titleSmall
                ?.copyWith(fontWeight: FontWeight.w700),
          ),
          IconButton(
            onPressed: onIncrement,
            iconSize: 18,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
