import 'package:flutter/material.dart';

import '../../models/product.dart';
import '../../models/wishlist_item.dart';
import '../../screens/product/product_detail_screen.dart';
import '../../services/wishlist_service.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String store;
  final String price;
  final double rating;

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.store,
    required this.price,
    required this.rating,
  });

  int get priceValue {
    return int.parse(
      price
          .replaceAll("Rp", "")
          .replaceAll(".", "")
          .replaceAll("/kg", "")
          .replaceAll(",", "")
          .trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = Product(
      image: image,
      name: name,
      store: store,
      price: priceValue,
      rating: rating,
      description:
          "$name merupakan produk segar berkualitas tinggi yang dipilih langsung dari pedagang terpercaya di PASARIN. Cocok untuk kebutuhan memasak sehari-hari dengan kualitas terbaik dan harga terjangkau.",
    );

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ProductDetailScreen(
              product: product,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 15),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 70,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Image.asset(
                image,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 18,
                      ),

                      const SizedBox(width: 4),

                      Text(rating.toString()),

                      const SizedBox(width: 10),

                      Expanded(
                        child: Text(
                          store,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    price,
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),

            Column(
              children: [

                IconButton(
                  onPressed: () {

                    WishlistService.instance.addItem(
                      WishlistItem(
                        image: image,
                        productName: name,
                        storeName: store,
                        price: priceValue,
                        rating: rating,
                      ),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        duration: const Duration(seconds: 1),
                        content: Text(
                          "$name ditambahkan ke Wishlist ❤️",
                        ),
                      ),
                    );
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.favorite),
                ),

                const SizedBox(height: 8),

                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProductDetailScreen(
                          product: product,
                        ),
                      ),
                    );
                  },
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  icon: const Icon(Icons.add_shopping_cart),
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}