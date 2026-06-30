class CartItem {
  final String image;
  final String productName;
  final String storeName;
  final int price;
  int quantity;

  CartItem({
    required this.image,
    required this.productName,
    required this.storeName,
    required this.price,
    required this.quantity,
  });

  int get totalPrice => price * quantity;
}