import 'package:flutter/material.dart';

import '../../models/wishlist_item.dart';
import '../../services/wishlist_service.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() =>
      _WishlistScreenState();
}

class _WishlistScreenState
    extends State<WishlistScreen> {

  @override
  Widget build(BuildContext context) {

    final items = WishlistService.instance.items;

    return Scaffold(

      backgroundColor: const Color(0xffF6F8F5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("Wishlist"),
      ),

      body: items.isEmpty
          ? _emptyWishlist()
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: items.length,
              itemBuilder: (_, index) {

                return wishlistItem(
                  items[index],
                );
              },
            ),
    );
  }

  Widget _emptyWishlist() {

    return const Center(

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(
            Icons.favorite_border,
            size: 90,
            color: Colors.grey,
          ),

          SizedBox(height: 15),

          Text(
            "Wishlist Masih Kosong",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10),

          Text(
            "Tambahkan produk favoritmu.",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget wishlistItem(
    WishlistItem item,
  ) {

    return Container(

      margin: const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(18),

        boxShadow: const [

          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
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
              borderRadius:
                  BorderRadius.circular(15),
            ),
            child: Image.asset(
              item.image,
              fit: BoxFit.contain,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(

            child: Column(

              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  item.productName,
                  style: const TextStyle(
                    fontWeight:
                        FontWeight.bold,
                    fontSize: 17,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  item.storeName,
                  style: const TextStyle(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 6),

                Row(
                  children: [

                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                      size: 18,
                    ),

                    const SizedBox(width: 5),

                    Text(
                      item.rating.toString(),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  "Rp ${item.price}",
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          IconButton(

            color: Colors.red,

            onPressed: () {

              setState(() {

                WishlistService.instance
                    .removeItem(item);

              });
            },

            icon: const Icon(
              Icons.favorite,
            ),
          ),
        ],
      ),
    );
  }
}