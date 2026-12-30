import 'package:flutter/material.dart';

import '../models/product.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/product_image.dart';
import '../widgets/swag_house_logo.dart';
import 'product_detail_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  static const double _freeShippingThreshold = 1500;
  static const double _shippingFee = 50;

  void _showCheckoutDialog(
    BuildContext context,
    AppState appState,
    double grandTotal,
    double savings,
  ) {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          title: const Row(
            children: <Widget>[
              Icon(
                Icons.check_circle_rounded,
                color: AppColors.christmasRed,
                size: 28,
              ),
              SizedBox(width: 10),
              Text(
                'Order Confirmed!',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                'Thank you for shopping with SWAG HOUSE. Your mock order total is ${AppFormat.thb(grandTotal)}.',
                style: const TextStyle(fontSize: 14, height: 1.4),
              ),
              if (savings > 0) ...<Widget>[
                const SizedBox(height: 8),
                Text(
                  'You saved ${AppFormat.thb(savings)} on this order!',
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.christmasRed,
                  ),
                ),
              ],
            ],
          ),
          actions: <Widget>[
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.pineGreen,
                foregroundColor: AppColors.white,
                elevation: 0,
              ),
              onPressed: () {
                appState.clearCart();
                Navigator.of(dialogContext).pop();
                appState.setTab(0);
              },
              child: const Text('Continue Shopping'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppState appState = AppStateScope.of(context);
    final List<CartItem> items = appState.cartItems;
    final double originalSubtotal = appState.cartOriginalSubtotal;
    final double itemsSubtotal = appState.cartTotal;
    final double totalSavings = appState.cartTotalSavings;
    final double shipping = items.isEmpty
        ? 0
        : (itemsSubtotal >= _freeShippingThreshold ? 0 : _shippingFee);
    final double grandTotal = itemsSubtotal + shipping;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          children: <Widget>[
            const SwagHouseLogo(size: 32),
            const SizedBox(width: 10),
            Text(
              'Cart (${appState.cartItemCount})',
              style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
            ),
          ],
        ),
        actions: <Widget>[
          if (items.isNotEmpty)
            TextButton(
              onPressed: () {
                appState.clearCart();
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('Cart cleared')));
              },
              child: const Text(
                'Clear',
                style: TextStyle(
                  color: AppColors.mediumGrey,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
      body: items.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceLight,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.shopping_cart_outlined,
                        size: 34,
                        color: AppColors.pineGreen,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Your shopping cart is empty',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Add your favorite SWAG HOUSE essentials to see them here.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppColors.mediumGrey),
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton(
                      onPressed: () => appState.setTab(0),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.christmasRed,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                      ),
                      child: const Text(
                        'Start Shopping',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: <Widget>[
                // Free shipping banner
                if (shipping > 0)
                  Container(
                    width: double.infinity,
                    color: AppColors.redTint,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 9,
                    ),
                    child: Text(
                      'Add ${AppFormat.thb(_freeShippingThreshold - itemsSubtotal)} more for FREE holiday shipping!',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.christmasRed,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    color: AppColors.greenTint,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 9,
                    ),
                    child: const Text(
                      'You unlocked FREE holiday shipping!',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.pineGreen,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (BuildContext context, int index) {
                      final CartItem item = items[index];
                      return _CartItemCard(
                        item: item,
                        onOpenProduct: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) =>
                                  ProductDetailScreen(product: item.product),
                            ),
                          );
                        },
                        onIncrement: () => appState.updateCartQuantity(item, 1),
                        onDecrement: () =>
                            appState.updateCartQuantity(item, -1),
                        onRemove: () {
                          appState.removeFromCart(item);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Removed ${item.product.name} from cart',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),

                // Price Summary Footer
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    border: Border(top: BorderSide(color: AppColors.border)),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: Color(0x0D000000),
                        blurRadius: 10,
                        offset: Offset(0, -3),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      _SummaryRow(
                        label: 'Subtotal (${appState.cartItemCount} items)',
                        value: AppFormat.thb(originalSubtotal),
                      ),
                      if (totalSavings > 0) ...<Widget>[
                        const SizedBox(height: 6),
                        _SummaryRow(
                          label: 'Holiday Savings',
                          value: '-${AppFormat.thb(totalSavings)}',
                          valueColor: AppColors.christmasRed,
                          isBold: true,
                        ),
                      ],
                      const SizedBox(height: 6),
                      _SummaryRow(
                        label: 'Shipping',
                        value: shipping == 0 ? 'FREE' : AppFormat.thb(shipping),
                        valueColor: shipping == 0
                            ? AppColors.pineGreen
                            : AppColors.charcoal,
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Divider(),
                      ),
                      Row(
                        children: <Widget>[
                          const Text(
                            'Total',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            AppFormat.thb(grandTotal),
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.w900,
                              color: AppColors.charcoal,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        height: 48,
                        child: ElevatedButton(
                          onPressed: () => _showCheckoutDialog(
                            context,
                            appState,
                            grandTotal,
                            totalSavings,
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.christmasRed,
                            foregroundColor: AppColors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'CHECKOUT  •  ${AppFormat.thb(grandTotal)}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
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

class _CartItemCard extends StatelessWidget {
  final CartItem item;
  final VoidCallback onOpenProduct;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onRemove;

  const _CartItemCard({
    required this.item,
    required this.onOpenProduct,
    required this.onIncrement,
    required this.onDecrement,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final Product product = item.product;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      padding: const EdgeInsets.all(10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          GestureDetector(
            onTap: onOpenProduct,
            child: SizedBox(
              width: 88,
              height: 108,
              child: ProductImage(
                imageUrl: product.imageUrl,
                category: product.category,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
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
                      child: GestureDetector(
                        onTap: onOpenProduct,
                        child: Text(
                          product.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            height: 1.25,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      tooltip: 'Remove item',
                      onPressed: onRemove,
                      icon: const Icon(
                        Icons.delete_outline_rounded,
                        size: 20,
                        color: AppColors.mediumGrey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: <Widget>[
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: item.selectedColor.color,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.black.withValues(alpha: 0.25),
                        ),
                      ),
                    ),
                    const SizedBox(width: 5),
                    Text(
                      '${item.selectedColor.name}  •  Size ${item.selectedSize}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.mediumGrey,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6,
                        children: <Widget>[
                          Text(
                            AppFormat.thb(item.lineTotal),
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: product.isOnSale
                                  ? AppColors.christmasRed
                                  : AppColors.charcoal,
                            ),
                          ),
                          if (product.isOnSale)
                            Text(
                              AppFormat.thb(item.lineOriginalTotal),
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: AppColors.mediumGrey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          InkWell(
                            onTap: onDecrement,
                            borderRadius: BorderRadius.circular(6),
                            child: const Padding(
                              padding: EdgeInsets.all(6),
                              child: Icon(Icons.remove, size: 16),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              '${item.quantity}',
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          InkWell(
                            onTap: onIncrement,
                            borderRadius: BorderRadius.circular(6),
                            child: const Padding(
                              padding: EdgeInsets.all(6),
                              child: Icon(Icons.add, size: 16),
                            ),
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
  final String label;
  final String value;
  final Color valueColor;
  final bool isBold;

  const _SummaryRow({
    required this.label,
    required this.value,
    this.valueColor = AppColors.charcoal,
    this.isBold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Text(
          label,
          style: const TextStyle(fontSize: 13.5, color: AppColors.darkGrey),
        ),
        const Spacer(),
        Text(
          value,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: isBold ? FontWeight.w800 : FontWeight.w700,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}
