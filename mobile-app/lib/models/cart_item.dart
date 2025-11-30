class CartItem {
  final int dishId;
  final String name;
  final double price;
  int quantity;

  CartItem({
    required this.dishId,
    required this.name,
    required this.price,
    this.quantity = 1,
  });

  double get totalPrice => price * quantity;
}