import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'screens/wishlist_screen.dart';
import 'screens/history_screen.dart';
import 'screens/review_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/track_order_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const FoodTimeApp());
}

class FoodTimeApp extends StatelessWidget {
  const FoodTimeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData,

      // Pode começar no Onboarding ou Login
      home: const OnboardingScreen(),

      routes: {
        '/login': (_) => const LoginScreen(),
        '/home': (_) => const HomeScreen(),
        '/register': (_) => const RegisterScreen(),
        '/wishlist': (_) => const WishlistScreen(),
        '/history': (_) => const HistoryScreen(),
        '/review': (_) => const ReviewScreen(),
        '/pagamento': (_) => const PaymentScreen(),
        '/rastreio': (_) => const TrackOrderScreen(),
        '/profile': (_) => const ProfileScreen(),
      },
    );
  }
}
