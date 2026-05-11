import 'package:go_router/go_router.dart';
import '../features/landing/landing_page.dart';
import '../features/auth/login_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    // Rota da Landing Page
    GoRoute(
      path: '/',
      builder: (context, state) => const LandingPage(),
    ),
    // Rota do Login
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
  ],
);