import 'package:flutter/material.dart';

import '../../models/market.dart';
import '../../data/products.dart';
import '../../widgets/home/product_card.dart';

class MarketDetailScreen extends StatelessWidget {
  final Market market;

  const MarketDetailScreen({
    super.key,
    required this.market,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F5),

      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: Text(market.name),
      ),

      body: ListView(
        children: [

          /// FOTO PASAR
          SizedBox(
            height: 220,
            child: Image.asset(
              market.image,
              fit: BoxFit.cover,
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Text(
                  market.name,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Row(
                  children: [

                    const Icon(
                      Icons.star,
                      color: Colors.amber,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      market.rating,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Spacer(),

                    const Icon(
                      Icons.location_on,
                      color: Colors.green,
                    ),

                    const SizedBox(width: 5),

                    Text(market.distance),

                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  children: [

                    const Icon(
                      Icons.access_time,
                      color: Colors.green,
                    ),

                    const SizedBox(width: 8),

                    Text(market.openTime),

                  ],
                ),

                const SizedBox(height: 15),

                Row(
                  children: [

                    const Icon(
                      Icons.local_shipping,
                      color: Colors.green,
                    ),

                    const SizedBox(width: 8),

                    Text(
                      "Ongkir mulai Rp${market.shippingCost}",
                    ),

                  ],
                ),

                const SizedBox(height: 35),

                const Text(
                  "Produk Populer",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                ...products.map(
                  (product) => ProductCard(
                    image: product.image,
                    name: product.name,
                    store: product.store,
                    price: "Rp${product.price}/kg",
                    rating: product.rating,
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}