import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/product_provider.dart';
import 'providers/auction_provider.dart';
import 'providers/rating_provider.dart';
import 'providers/coupon_provider.dart';
import 'utils/auth_wrapper.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/products_screen.dart';
import 'screens/product_details_screen.dart';
import 'screens/add_product_screen.dart';
import 'screens/auctions_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Firebase (Note: In a real app, you'd need to configure Firebase properly)
  // For this demo, we'll handle the case where Firebase is not configured
  try {
    await Firebase.initializeApp();
  } catch (e) {
    print('Firebase initialization failed: $e');
    // Continue without Firebase for demo purposes
  }
  
  runApp(const SouqSyriaApp());
}

class SouqSyriaApp extends StatelessWidget {
  const SouqSyriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => AuctionProvider()),
        ChangeNotifierProvider(create: (_) => RatingProvider()),
        ChangeNotifierProvider(create: (_) => CouponProvider()),
      ],
      child: MaterialApp(
        title: 'السوق السورية الإلكترونية',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          fontFamily: 'Arial',
          textTheme: const TextTheme(
            bodyLarge: TextStyle(fontSize: 16),
            bodyMedium: TextStyle(fontSize: 14),
            titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        home: const AuthWrapper(),
        routes: {
          '/home': (context) => const HomeScreen(),
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/products': (context) => const ProductsScreen(),
          '/product-details': (context) => const ProductDetailsScreen(),
          '/add-product': (context) => const AddProductScreen(),
          '/auctions': (context) => const AuctionsScreen(),
          '/cart': (context) => const CartScreen(),
          '/settings': (context) => const SettingsScreen(),
        },
      ),
    );
  }
}

