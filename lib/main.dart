import 'package:flutter/material.dart';

import 'theme/app_theme.dart';

import 'screens/splash/splash_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/cart/cart_screen.dart';
import 'screens/checkout/checkout_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/wishlist/wishlist_screen.dart';
import 'screens/navigation/bottom_nav_screen.dart';

void main() {
  runApp(const PasarinApp());
}

class PasarinApp extends StatelessWidget {
  const PasarinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PASARIN',

      theme: AppTheme.lightTheme,

      initialRoute: "/",

      routes: {
        "/": (context) => const SplashScreen(),
        "/login": (context) => const LoginScreen(),
        "/register": (context) => const RegisterScreen(),
        "/home": (context) => const BottomNavScreen(),
        "/cart": (context) => const CartScreen(),
        "/checkout": (context) => const CheckoutScreen(),
        "/profile": (context) => const ProfileScreen(),
        "/wishlist": (context) => const WishlistScreen(),
      },
    );
  }
}