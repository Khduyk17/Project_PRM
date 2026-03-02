import 'package:flutter/material.dart';
import '../views/auth/splash_screen.dart';
import '../views/auth/onboarding_screen.dart';
import '../views/auth/login_screen.dart';
import '../views/auth/signup_screen.dart';
import '../views/main_shell.dart';
import '../views/profile/edit_profile_screen.dart';
import '../views/home/search_screen.dart';
import '../views/cart/checkout_screen.dart';
import '../views/cart/order_success_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String mainShell = '/main_shell'; // Tabs: Home, Wishlist, Cart, Order, Profile
  static const String profileEdit = '/profile/edit';
  static const String searchFilter = '/search';
  static const String checkout = '/checkout';
  static const String orderSuccess = '/order/success';
  static const String defaultRoute = '/not_found';

  // Navigation Keys có thể cần thiết nếu xài navigatorKey ở root
  static final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case mainShell:
        return MaterialPageRoute(builder: (_) => const MainShell());
      case profileEdit:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      case searchFilter:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      case checkout:
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());
      case orderSuccess:
        return MaterialPageRoute(builder: (_) => const OrderSuccessScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Screen Placeholder')),
            body: Center(
              child: Text(
                'Route: ${settings.name}\nChưa trang bị giao diện!',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        );
    }
  }
}
