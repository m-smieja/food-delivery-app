import 'package:flutter/foundation.dart';
import '../models/cart_item.dart';

class CartProvider with ChangeNotifier {
  final Map<int, CartItem> _items = {};
  int? _restaurantId;
  String? _restaurantName;

  Map<int, CartItem> get items => {..._items};
  int get itemCount => _items.length;
  
  double get totalAmount {
    return _items.values.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  int? get restaurantId => _restaurantId;
  String? get restaurantName => _restaurantName;

  void addItem(int restaurantId, String restaurantName, int dishId, String name, double price) {
    // Jeśli zmiana restauracji, wyczyść koszyk
    if (_restaurantId != null && _restaurantId != restaurantId) {
      _items.clear();
    }
    
    _restaurantId = restaurantId;
    _restaurantName = restaurantName;

    if (_items.containsKey(dishId)) {
      _items[dishId]!.quantity++;
    } else {
      _items[dishId] = CartItem(
        dishId: dishId,
        name: name,
        price: price,
      );
    }
    notifyListeners();
  }

  void removeItem(int dishId) {
    _items.remove(dishId);
    if (_items.isEmpty) {
      _restaurantId = null;
      _restaurantName = null;
    }
    notifyListeners();
  }

  void updateQuantity(int dishId, int quantity) {
    if (quantity <= 0) {
      removeItem(dishId);
    } else {
      _items[dishId]?.quantity = quantity;
      notifyListeners();
    }
  }

  void clear() {
    _items.clear();
    _restaurantId = null;
    _restaurantName = null;
    notifyListeners();
  }

  List<Map<String, int>> toOrderItems() {
    return _items.values
        .map((item) => {'dish_id': item.dishId, 'quantity': item.quantity})
        .toList();
  }
}