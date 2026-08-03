import 'package:go_router/go_router.dart';

import '../../screens/auth/login_page.dart';
import '../../screens/onboarding/onboarding_page.dart';
import '../../screens/splash/splash_page.dart';
import '../../screens/auth/register_page.dart';
import '../../screens/auth/profile_setup_page.dart';
import '../../screens/home/home_page.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [

    GoRoute(
      path: '/',
      builder: (context, state) => const SplashPage(),
    ),

    GoRoute(
      path: '/onboarding',
      builder: (context, state) => const OnboardingPage(),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),

    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),

    GoRoute(
      path: '/profile-setup',
      builder: (context, state) => const ProfileSetupPage(),
    ),

    GoRoute(
      path: '/home',
      builder: (context, state) => const HomePage(),
    ),
  ],
);