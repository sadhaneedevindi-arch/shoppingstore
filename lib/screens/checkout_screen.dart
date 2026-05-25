import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../models/cart_provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/order_model.dart';
import 'main_screen.dart';

class CheckoutScreen extends StatefulWidget {
  final CartProvider cart;
  final double total;

  const CheckoutScreen(
    {super.key, 
    required this.cart, 
    required this.total}
  );

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _delivery = 'standard';

  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addCtrl = TextEditingController();
  final _cityCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  final _provinceCtrl = TextEditingController();

  double get _deliveryFee => _delivery == 'express' ? 350 : 0;
  double get _grandTotal => widget.total + _deliveryFee;

  @override
  void dispose () {
    _nameCtrl.dispose(); 
    _phoneCtrl.dispose();
    _addCtrl.dispose();
    _cityCtrl.dispose();
    _postalCtrl.dispose();
    _provinceCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext content) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon : const Icon(Icons.arrow_back_ios, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Ckeckout'),
      ),
      body: Column(
        children: [
          _stepIndicator(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _addressForm(),
                  const SizedBox(height: 8),
                  _deliveryMethod(),
                ],
              ),
            ),
          ),
          _bottomBar(context),
        ],
      ),
    );
  }

  Widget _stepIndicator() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.symmetric(vertical:16),
    child : Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _step(1, 'Address', true),
        _connector(),
        _step(2, 'Payment', false),
        _connector(),
        _step(3, 'Confirm', false),
      ],
    ),
  );

  Widget _step(int n, String label, bool active) => Column (
    children: [
      Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: active 
              ? AppColors.primary 
              : const Color(0xFFE0E0E0),
          shape: BoxShape.circle,
          border: active
              ? null
              : Border.all(
                  color: AppColors.border, 
                  width: 0.8
                ),
      
        ),
        child: Center(
          child: Text('$n',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: 
              active ? AppColors.white : AppColors.greyText,
          
            ), 
          ),
        ),
      ),
      const SizedBox(height: 4),

      Text(
        label,
        style: TextStyle(
          fontSize: 11,
          color: 
            active ? AppColors.primary : AppColors.greyText,
          fontWeight: active
            ? FontWeight.w600
            : FontWeight.normal)),
    ],
  );

  Widget _connector() => Container(
    width: 52,
    height: 1,
    margin: const EdgeInsets.only(bottom: 20),
    color: AppColors.border,
  );

  Widget _addressForm() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Delivery Address',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText,
        ),
        ),
        const SizedBox(height: 16),
        _field('Full Name', 'Your Full Name', _nameCtrl),
        const SizedBox(height: 12),
        _field('Phone Number', '+94---------', _phoneCtrl, type: TextInputType.phone),
        const SizedBox(height: 12),
        _field('Address', '', _addCtrl),
        const SizedBox(height: 12),
        _field('City', '', _cityCtrl),
        const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _field('Postal Code', '', _postalCtrl,
                type: TextInputType.number)),
                const SizedBox(width: 12),
                Expanded(
                  child:
                    _field('Province', '', _provinceCtrl)),
            ],
          ), 
      ],
    ),
  );

  Widget _field(String label, String hint, TextEditingController ctrl,
      {TextInputType type = TextInputType.text}) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.greyText,
            fontWeight: FontWeight.w500)
          ),
          const SizedBox(height: 6),
          TextField(
              controller: ctrl,
              keyboardType: type,
              decoration: InputDecoration(hintText: hint)),
        ],
      );

  Widget _deliveryMethod() => Container(
    color: AppColors.white,
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Delivery Method',
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
          color: AppColors.darkText)
        ),
        const SizedBox(height: 12),
        _deliveryOption('standard', 'Standard Delivery',
        '3-5 business days', 'Free', AppColors.green),
        const SizedBox(height: 10),
        _deliveryOption('express', 'Express Delivery',
        '1-2 business days', 'Rs. 350', AppColors.darkText),
      ],
    ),    
  );

  Widget _deliveryOption(String val, String title, String sub,
      String price, Color pc) {
        final sel = _delivery == val;
        return GestureDetector(
          onTap: () => setState(() => _delivery = val),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: sel ? AppColors.lightBlue : AppColors.white,
                border: Border.all(
                  color: sel ? AppColors.primary : AppColors.border,
                  width: sel ? 1.5 : 0.8,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.darkText)),
                      Text(sub,
                      style: const TextStyle(
                        fontSize: 11, color: AppColors.greyText)),
                    ],
                  ),
                ),
                Text(price,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: pc)),
              ],
            ),
          ),
        );
      }

  Widget _bottomBar(BuildContext ctx) => Container(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
    color: AppColors.white,
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Order Total',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.darkText)),
            Text('Rs. ${_grandTotal.toStringAsFixed(0)}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.primary)),
          ],
        ),
        const SizedBox(height: 12),
        ElevatedButton(
          onPressed: () => _confirm(ctx),
          child: const Text('PLACE ORDER'),
        ),
      ],
    ),
  );

  void _confirm(BuildContext ctx) async {

    final user = FirebaseAuth.instance.currentUser;

    final order = OrderModel(
      userEmail: user?.email ?? "", 
      address: _addCtrl.text, 
      total: _grandTotal, 
      
      items: widget.cart.items.map((item) {
        return {
          'name': item.product.name,
          'price': item.product.price,
          'quantity': item.quantity,
        };
      }) .toList(),
      
      date: DateTime.now().toString(),
    );

    await FirebaseFirestore.instance
        .collection('orders')
        .add(order.toMap());

    showDialog(
      context: ctx,
      barrierDismissible: false,

      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16)
        ),
        
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(
                color: Color(0xFFE8F5E9),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check_circle,
                color: AppColors.green, 
                size: 40
              ),
            ),
            const SizedBox(height: 16),

            const Text(
              'Order Placed!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              'Your order has been placed successfully. Thank you for shopping!',
              textAlign: TextAlign.center,
              style:
                  TextStyle(color: AppColors.greyText, fontSize: 13),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              widget.cart.clear();

              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                  builder: (_) => const MainScreen(),
                ),
                (route) => false,
              );
            },
            
            child: const Text (
              'Back to Home',
              style: TextStyle(
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
