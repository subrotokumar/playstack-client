import 'package:go_router/go_router.dart';
import 'package:playstack/presentation/home/home_screen.dart';
import 'package:playstack/presentation/splash/splash_screen.dart';

final routerConfig = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => HomeScreen(),
    ),
  ],
);