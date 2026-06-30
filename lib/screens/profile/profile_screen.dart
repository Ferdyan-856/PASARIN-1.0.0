import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget menuTile(
    IconData icon,
    String title,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.green.shade100,
          child: Icon(
            icon,
            color: Colors.green,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF6F8F5),

      appBar: AppBar(
        title: const Text("Profil"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 55,
              backgroundColor: Colors.green,
              child: Icon(
                Icons.person,
                color: Colors.white,
                size: 60,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              "Barbiel",
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              "barbiel@email.com",
              style: TextStyle(
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 30),

            menuTile(
              Icons.shopping_bag,
              "Pesanan Saya",
              () {},
            ),

            menuTile(
              Icons.favorite,
              "Wishlist",
              () {
                Navigator.pushNamed(
                  context,
                  "/wishlist",
                );
              },
            ),

            menuTile(
              Icons.location_on,
              "Alamat",
              () {},
            ),

            menuTile(
              Icons.settings,
              "Pengaturan",
              () {},
            ),

            menuTile(
              Icons.info,
              "Tentang PASARIN",
              () {},
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 15,
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.logout),
                label: const Text("Keluar"),
              ),
            ),

            const SizedBox(height: 20),

            Column(
  children: const [
    Text(
      "PASARIN",
      style: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    ),
    SizedBox(height: 8),
    Text(
      "Belanja Mudah Tanpa Keluar Rumah",
      style: TextStyle(
        color: Colors.grey,
      ),
    ),
  ],
)
          ],
        ),
      ),
    );
  }
}