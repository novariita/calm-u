import 'package:go_router/go_router.dart';

import '../../screens/auth/login_page.dart';
import '../../screens/onboarding/onboarding_page.dart';
import '../../screens/splash/splash_page.dart';
import '../../screens/auth/register_page.dart';
import '../../screens/auth/profile_setup_page.dart';
import '../../screens/home/home_page.dart';
import '../../screens/checkin/checkin_page.dart';
import '../../screens/coping/coping_page.dart';
import '../../screens/profile/profile_page.dart';
import '../../screens/stress_trigger/stress_trigger_page.dart';
import '../../screens/coping_detail/coping_detail_page.dart';
import '../../screens/reflection/reflection_page.dart';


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

    GoRoute(
      path: '/check-in',
      builder: (context, state) => const CheckInPage(),
    ),

    GoRoute(
      path: '/coping',
      builder: (context, state) => const CopingPage(),
    ),

    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfilePage(),
    ),

    GoRoute(
      path: '/stress-trigger',
      builder: (context, state) => const StressTriggerPage(),
    ),

    GoRoute(
      path: '/coping-detail',
      builder: (context, state) => const CopingDetailPage(),
    ),

    GoRoute(
      path: '/reflection',
      builder: (context, state) => const ReflectionPage(),
    ),
  ],
);