import '../models/wishlist_item.dart';

class WishlistService {
  static final WishlistService instance =
      WishlistService._internal();

  WishlistService._internal();

  final List<WishlistItem> items = [];

  void addItem(WishlistItem item) {
    final exist = items.any(
      (e) => e.productName == item.productName,
    );

    if (!exist) {
      items.add(item);
    }
  }

  void removeItem(WishlistItem item) {
    items.remove(item);
  }

  bool isFavorite(String productName) {
    return items.any(
      (e) => e.productName == productName,
    );
  }
}