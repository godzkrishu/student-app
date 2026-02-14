import 'package:go_router/go_router.dart';
import 'package:student_app/feature/auth/screen/login_screen.dart';
import 'package:student_app/feature/auth/screen/signup_screen.dart';
import 'package:student_app/feature/dashboard/screen/home_screen.dart';
import 'package:student_app/feature/splash/screens/splash_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/splash', 
  routes: [
      GoRoute(
        path: '/splash',
         name: 'splash',
         builder:(context, state)=> const SplashScreen(),
      ),
       GoRoute(
        path: '/login',
         name: 'login',
         builder:(context, state)=> const LoginPage(),
      ),
      GoRoute(
      path: '/signup',
      name: 'signup',
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: '/home',
      name: 'home',
      builder: (context, state)=>const HomePage(),
    ),
  ]
);
