import 'package:flutter/material.dart';
import '../../models/product.dart';
import '../../models/cart_item.dart';
import '../../models/wishlist_item.dart';
import '../../services/cart_service.dart';
import '../../services/wishlist_service.dart';

class ProductDetailScreen extends StatefulWidget {
  final Product product;

  const ProductDetailScreen({
    super.key,
    required this.product,
  });

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {

  int qty = 1;

  @override
  Widget build(BuildContext context) {

    final product = widget.product;

    return Scaffold(
      backgroundColor: const Color(0xffF6F8F5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: Text(product.name),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Container(
              width: double.infinity,
              height: 260,
              color: Colors.white,
              padding: const EdgeInsets.all(25),
              child: Image.asset(
                product.image,
                fit: BoxFit.contain,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    product.name,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    product.store,
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [

                      const Icon(
                        Icons.star,
                        color: Colors.amber,
                      ),

                      const SizedBox(width: 5),

                      Text(
                        product.rating.toString(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Text(
                    "Rp ${product.price}",
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Text(
                    "Deskripsi",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    product.description,
                    style: const TextStyle(
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: [

                      IconButton(
                        onPressed: () {
                          if (qty > 1) {
                            setState(() {
                              qty--;
                            });
                          }
                        },
                        icon: const Icon(
                          Icons.remove_circle,
                        ),
                      ),

                      Text(
                        qty.toString(),
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            qty++;
                          });
                        },
                        icon: const Icon(
                          Icons.add_circle,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  Row(
                    children: [

                      Expanded(
                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.red,
                            side: const BorderSide(
                              color: Colors.red,
                            ),
                            padding:
                                const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                          ),
                          onPressed: () {

                            WishlistService.instance.addItem(
                              WishlistItem(
                                image: product.image,
                                productName: product.name,
                                storeName: product.store,
                                price: product.price,
                                rating: product.rating,
                              ),
                            );

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Produk ditambahkan ke Wishlist ❤️",
                                ),
                              ),
                            );
                          },
                          child: const Icon(
                            Icons.favorite,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        flex: 3,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            padding:
                                const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                          ),

                          onPressed: () {

                            CartService.instance.addItem(
                              CartItem(
                                image: product.image,
                                productName: product.name,
                                storeName: product.store,
                                price: product.price,
                                quantity: qty,
                              ),
                            );

                            ScaffoldMessenger.of(context)
                                .showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Produk berhasil ditambahkan ke keranjang",
                                ),
                              ),
                            );

                            Navigator.pop(context);
                          },

                          child: const Text(
                            "Tambah ke Keranjang",
                          ),
                        ),
                      ),

                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}