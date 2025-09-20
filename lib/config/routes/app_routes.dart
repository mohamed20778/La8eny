
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:la8eny/config/routes/routes_name.dart';

import '../../feature/auth/sign_up/presentation/screens/sign_up_screen.dart';
GlobalKey<NavigatorState> navigationKey = GlobalKey<NavigatorState>();

final routes=GoRouter(
  navigatorKey:navigationKey,
initialLocation: AppRoutes.signUp,
  routes: [
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, state) => const SignUpScreen(),
    ),
  ]
);