import '../models/cart_item.dart';

class CartService {
  static final CartService instance = CartService._internal();

  CartService._internal();

  final List<CartItem> items = [];

  void addItem(CartItem item) {
    final index = items.indexWhere(
      (e) =>
          e.productName == item.productName &&
          e.storeName == item.storeName,
    );

    if (index != -1) {
      items[index].quantity += item.quantity;
    } else {
      items.add(item);
    }
  }

  void removeItem(CartItem item) {
    items.remove(item);
  }

  void increaseQty(CartItem item) {
    item.quantity++;
  }

  void decreaseQty(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    }
  }

  int get subtotal {
    return items.fold(
      0,
      (sum, item) => sum + item.totalPrice,
    );
  }

  void clearCart() {
    items.clear();
  }
}