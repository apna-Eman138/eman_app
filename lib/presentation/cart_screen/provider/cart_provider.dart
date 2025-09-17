


import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  final List<Map<String, dynamic>> _cartItems = [];

  List<Map<String, dynamic>> get cartItems => _cartItems;

  void addToCart(Map<String, dynamic> item) {
    // If item already exists, increase quantity
    final index = _cartItems.indexWhere((e) => e["name"] == item["name"]);
    if (index != -1) {
      _cartItems[index]["quantity"] += 1;
    } else {
      _cartItems.add({
        "name": item["name"],
        "price": item["price"],
        "image": item["image"],
        "quantity": 1,
      });
    }
    notifyListeners();
  }

  void removeFromCart(Map<String, dynamic> item) {
    _cartItems.removeWhere((e) => e["name"] == item["name"]);
    notifyListeners();
  }

  void increaseQuantity(int index) {
    _cartItems[index]["quantity"] += 1;
    notifyListeners();
  }

  void decreaseQuantity(int index) {
    // ✅ Prevent going below 1
    if (_cartItems[index]["quantity"] > 1) {
      _cartItems[index]["quantity"] -= 1;
      notifyListeners();
    }
  }

  void removeSelectedItems(List<int> indexes) {
    indexes.sort((a, b) => b.compareTo(a)); // remove from last to first
    for (var i in indexes) {
      cartItems.removeAt(i);
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  double get totalAmount {
    double total = 0;
    for (var item in _cartItems) {
      total += item["price"] * item["quantity"];
    }
    return total;
  }
}

