import 'package:flutter/material.dart';

import '../../services/cart_service.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = CartService.instance.items;

    final subtotal = CartService.instance.subtotal;
    const ongkir = 15000;
    final total = subtotal + ongkir;

    return Scaffold(
      backgroundColor: const Color(0xffF6F8F5),
      appBar: AppBar(
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        title: const Text("Checkout"),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                cardAlamat(),
                const SizedBox(height: 20),
                cardProduk(items),
                const SizedBox(height: 20),
                cardPengiriman(),
                const SizedBox(height: 20),
                cardPembayaran(),
                const SizedBox(height: 20),
                cardRingkasan(subtotal, ongkir, total),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 8,
                  color: Colors.black12,
                )
              ],
            ),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    CartService.instance.clearCart();

                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(18),
                        ),
                        title: const Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: Colors.green,
                            ),
                            SizedBox(width: 10),
                            Text("Pesanan Berhasil"),
                          ],
                        ),
                        content: const Text(
                          "Terima kasih telah berbelanja di PASARIN.\nPesanan Anda sedang diproses.",
                        ),
                        actions: [
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                            ),
                            onPressed: () {
                              Navigator.pop(context);
                              Navigator.popUntil(
                                context,
                                ModalRoute.withName("/home"),
                              );
                            },
                            child: const Text("Selesai"),
                          )
                        ],
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 16,
                    ),
                  ),
                  child: Text(
                    "Bayar Rp$total",
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget cardAlamat() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.location_on, color: Colors.green),
              SizedBox(width: 8),
              Text(
                "Alamat Pengiriman",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              )
            ],
          ),
          SizedBox(height: 12),
          Text(
            "Barbiel",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 5),
          Text(
            "Jl. Raya Bekasi Utara No. 10\nBekasi, Jawa Barat",
          ),
        ],
      ),
    );
  }

  Widget cardProduk(List items) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Produk",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          const SizedBox(height: 15),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 15),
              child: Row(
                children: [
                  Image.asset(
                    item.image,
                    width: 55,
                    height: 55,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Text(item.productName),
                  ),
                  Text("x${item.quantity}")
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget cardPengiriman() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Icon(Icons.local_shipping,
              color: Colors.orange),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              "Pengiriman Instan\nEstimasi 30-60 menit",
            ),
          ),
          Text(
            "Rp15.000",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  Widget cardPembayaran() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Icon(Icons.account_balance_wallet,
              color: Colors.blue),
          SizedBox(width: 12),
          Expanded(
            child: Text("Metode Pembayaran"),
          ),
          Text(
            "COD",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          )
        ],
      ),
    );
  }

  Widget cardRingkasan(
      int subtotal, int ongkir, int total) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          row("Subtotal", subtotal),
          row("Ongkir", ongkir),
          const Divider(),
          row("Total", total, bold: true),
        ],
      ),
    );
  }

  Widget row(
    String title,
    int value, {
    bool bold = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: bold
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
          Text(
            "Rp$value",
            style: TextStyle(
              fontWeight: bold
                  ? FontWeight.bold
                  : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}