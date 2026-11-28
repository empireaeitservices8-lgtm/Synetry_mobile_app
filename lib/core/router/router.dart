import 'package:go_router/go_router.dart';
import 'package:synentry_app/features/pathway/pathway_screen.dart';
import 'package:synentry_app/features/pathway/payment_screen.dart';
import 'package:synentry_app/features/splash/presentation/splash_screen.dart';
import 'package:synentry_app/features/splash/presentation/welcome_screen.dart';

class AppRouter {
  AppRouter._();

  static const String splash = '/';
  static const String welcome = '/welcome';
  static const String phoneLogin = '/phone-login';
  static const String otpVerification = '/otp-verification';
  static const String pathway = '/pathway';
  static const String confirmPay = '/payment';

  static final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: [
      GoRoute(
        path: splash,
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: welcome,
        name: 'welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: pathway,
        name: 'pathway',
        builder: (context, state) => const ChoosePathwayScreen(),
      ),
      GoRoute(
        path: confirmPay,
        name: 'payment',
        builder: (context, state) => const MembershipPaymentScreen(),
      ),
    ],
  );
}
