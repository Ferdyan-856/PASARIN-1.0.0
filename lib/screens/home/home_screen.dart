import 'package:flutter/material.dart';

import '../../widgets/home/category_card.dart';
import '../../widgets/home/home_header.dart';
import '../../widgets/home/market_card.dart';
import '../../widgets/home/product_card.dart';
import '../../widgets/home/promo_banner.dart';
import '../../widgets/home/search_bar_widget.dart';
import '../../data/products.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String search = "";

  @override
  Widget build(BuildContext context) {

    final filteredProducts = products.where((product) {

      final keyword = search.toLowerCase();

      return product.name.toLowerCase().contains(keyword) ||
          product.store.toLowerCase().contains(keyword);

    }).toList();
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F5),

      body: ListView(
        children: [

          const HomeHeader(),
          Padding(
  padding: const EdgeInsets.fromLTRB(20, 20, 20, 5),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

      const Text(
        "Halo, Barbiel 👋",
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),

      const SizedBox(height: 5),

      Text(
        "Mau belanja apa hari ini?",
        style: TextStyle(
          fontSize: 16,
          color: Colors.grey.shade700,
        ),
      ),

    ],
  ),
),

          const Padding(
            padding: EdgeInsets.all(20),
            child: SearchBarWidget(),
          ),

          const PromoBanner(),
          const SizedBox(height: 30),

          // =========================
          // PASAR TERDEKAT
          // =========================

          Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [

      const Text(
        "Pasar Terdekat",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      TextButton(
        onPressed: () {},
        child: const Text(
          "Lihat Semua",
          style: TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

    ],
  ),
),
          const SizedBox(height: 15),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [

                MarketCard(
                  image: "assets/images/markets/pasar_babelan.jpg",
                  marketName: "Pasar Babelan",
                  distance: "1.2 km",
                  rating: "8.1",
                  openTime: "01.00 - 23.50",
                ),

                MarketCard(
                  image: "assets/images/markets/pasar_bersih_duta_harapan.jpg",
                  marketName: "Pasar Bersih Duta Harapan",
                  distance: "1.2 km",
                  rating: "6.0",
                  openTime: "05.00 - 17.00",
                ),

                MarketCard(
                  image: "assets/images/markets/pasar_wisma_asri.jpg",
                  marketName: "Pasar Wisma Asri",
                  distance: "1.2 km",
                  rating: "8.5",
                  openTime: "01.00 - 23.00",
                ),
              ],
            ),
          ),

          const SizedBox(height: 80),

          // =========================
          // PRODUK POPULER
          // =========================

          Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [

      const Text(
        "Produk Populer",
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),

      TextButton(
        onPressed: () {},
        child: const Text(
          "Lihat Semua",
          style: TextStyle(
            color: Colors.green,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

    ],
  ),
),

          const SizedBox(height: 15),

          Padding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  child: Column(
    children: products.map((product) {
      return ProductCard(
        image: product.image,
        name: product.name,
        store: product.store,
        price: "Rp${product.price}/kg",
        rating: product.rating,
      );
    }).toList(),
  ),
),

          const SizedBox(height: 35),

          
        ],
      ),
    );
  }
}