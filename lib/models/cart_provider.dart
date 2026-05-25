import 'package:flutter/foundation.dart';
import 'product.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
 
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items   => _items;
  int    get itemCount => _items.fold(0, (s, i) => s + i.quantity);
  double get subtotal  => _items.fold(0.0, (s, i) => s + i.totalPrice);
  double get discount  => subtotal > 10000 ? 1000 : 0;
  double get total     => subtotal - discount;

  void addItem(Product p, String size, String color) {
    final idx = _items.indexWhere((i) =>
        i.product.id == p.id &&
        i.selectedSize == size &&
        i.selectedColor == color);
        
    if (idx >= 0) {
      _items[idx].quantity++;
    } else {
      _items.add(CartItem(
        product: p, 
        selectedSize: size, 
        selectedColor: color
      ));
    }
    saveCart();
    notifyListeners();
  }

  void removeItem(int idx) { 
    _items.removeAt(idx); 
    saveCart();
    notifyListeners(); 
  
  }
  void increment(int idx)  { 
    _items[idx].quantity++; 
    saveCart();
    notifyListeners(); 
  }

  void decrement(int idx) {
    if (_items[idx].quantity > 1) { 
      _items[idx].quantity--; 
    } else { 
      _items.removeAt(idx); 
    }
    saveCart();
    notifyListeners();
  }

  void clear() { 
    _items.clear();
    saveCart(); 
    notifyListeners(); 
  }

  Future<void> saveCart() async{
    final prefs = await SharedPreferences.getInstance();

    final cartData = _items.map((item) {
      return {
        'name':item.product.name,
        'price':item.product.price,
        'quantity':item.quantity,
      };
    }).toList();

    await prefs.setString('cart', jsonEncode(cartData));
  }
}
