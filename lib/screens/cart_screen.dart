import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/cart_provider.dart';
import '../widgets/widget.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  final CartProvider cart;

  const CartScreen({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Cart'),
        automaticallyImplyLeading: false,
      ),
      body: ListenableBuilder(
        listenable: cart,
        builder: (ctx, _) => cart.items.isEmpty
            ? _emptyCart(ctx)
            : Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      _itemsSection(ctx),
                      const SizedBox(height: 8),
                      _summarySection(),
                    ],
                  ),
                ),
                _checkoutBar(ctx),
              ],
            ),
      ),
    );
  }
  Widget _emptyCart(BuildContext ctx) => const Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.shopping_cart_outlined, 
          size: 80, 
          color: AppColors.greyText,
        ),
        SizedBox(height: 16),
        Text(
          'Your cart is empty',
         style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: AppColors.darkText,
         ),
        ),
        SizedBox(height: 8),
        Text(
          'Add items to get started',
          style: TextStyle(color: AppColors.greyText),
        ),
      ],
    ),
  );

  Widget _itemsSection(BuildContext ctx) => Container(
    color: AppColors.white,
    child: Column(
      children: cart.items.asMap().entries.map((entry) {
        final i = entry.key;
        final item = entry.value;
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      item.product.imagePath,
                      width: 76,
                      height: 76,
                      fit: BoxFit.cover,

                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 76,
                          height: 76,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.broken_image),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.product.name,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.darkText)
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Size ${item.selectedSize}',
                          style: const TextStyle(
                            fontSize: 11,
                            color: AppColors.greyText),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Rs. ${fmtPrice(item.product.price)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary),
                        ),
                        const SizedBox(height: 8),
                        _qtyControl(ctx, i),
                      ],
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      GestureDetector(
                        onTap: () => cart.removeItem(i),
                        child: const Icon(Icons.delete_outline,
                        size: 20, color: AppColors.greyText),
                      ),
                      const SizedBox(height: 6),
                      GestureDetector(
                        onTap: () => cart.removeItem(i),
                        child: const Text('Remove',
                        style: TextStyle(
                          fontSize: 11,
                          color: AppColors.red)
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (i < cart.items.length - 1)
              const Divider(height: 0, indent: 14, endIndent: 14),
          ],
        );
      }).toList(),
    ),
  );

  Widget _qtyControl(BuildContext ctx, int i) => Row(
    children: [
      _qBtn(Icons.remove, () => cart.decrement(i)),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text('${cart.items[i].quantity}',
        style: const TextStyle(
          fontSize: 14, fontWeight: FontWeight.bold)),
      ),
      _qBtn(Icons.add, () => cart.increment(i)),
    ],
  );

  Widget _qBtn(IconData icon, VoidCallback fn) => GestureDetector(
    onTap: fn,
    child: Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Icon(icon, size: 14, color: AppColors.darkText),
    ),
  );

  Widget _summarySection() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Order Summary',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText
        ),
        ),
        const SizedBox(height: 14),
        const Divider(height: 0),
        const SizedBox(height: 12),
        _row('Subtotal (${cart.itemCount} items)',
        'Rs. ${fmtPrice(cart.subtotal)}',
        AppColors.greyText, AppColors.greyText),
        const SizedBox(height: 8),
        _row('Delivery', 'Free', AppColors.greyText,
        AppColors.green),
        if (cart.discount > 0) ...[
          const SizedBox(height: 8),
          _row('Discount',
          '− Rs. ${fmtPrice(cart.discount)}',
          AppColors.greyText, AppColors.red),
        ],
        const SizedBox(height: 12),
        const Divider(height: 0),
        const SizedBox(height: 12),
        _row('Total', 'Rs. ${fmtPrice(cart.total)}',
        AppColors.darkText, AppColors.primary,
        bold: true),
      ],
    ),
  );

  Widget _row(String l, String v, Color lc, Color vc,
      {bool bold = false}) =>
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(l,
              style: TextStyle(
                  fontSize: bold ? 15 : 13,
                  color: lc,
                  fontWeight:
                      bold ? FontWeight.bold : FontWeight.normal)),
          Text(v,
              style: TextStyle(
                  fontSize: bold ? 15 : 13,
                  color: vc,
                  fontWeight:
                      bold ? FontWeight.bold : FontWeight.w500)),
        ],
      );

  Widget _checkoutBar(BuildContext ctx) => Container(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
    color: AppColors.white,
    child: ElevatedButton(
      onPressed: () => Navigator.push(
        ctx,
        MaterialPageRoute(
          builder: (_) =>
            CheckoutScreen(cart: cart, total: cart.total),
        ),
      ),
      child: const Text('PROCEED TO CHECKOUT'),
    ),
  );
}
