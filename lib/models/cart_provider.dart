import 'package:flutter/foundation.dart';
import 'product.dart';
 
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
      _items.add(CartItem(product: p, selectedSize: size, selectedColor: color));
    }
    notifyListeners();
  }

  void removeItem(int idx) { _items.removeAt(idx); notifyListeners(); }
  void increment(int idx)  { _items[idx].quantity++; notifyListeners(); }
  void decrement(int idx) {
    if (_items[idx].quantity > 1) { _items[idx].quantity--; }
    else { _items.removeAt(idx); }
    notifyListeners();
  }
  void clear() { _items.clear(); notifyListeners(); }
}
