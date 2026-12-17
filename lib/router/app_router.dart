import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mcddemo/screens/home_screen.dart';

import '../screens/forgot_password_screen.dart';
import '../screens/login_screen.dart';
import '../screens/registration_screen.dart';
import '../screens/pki_authentication_screen.dart';
import '../screens/lock_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/unlock',
  routes: [
    GoRoute(path: '/', builder: (context, state) => LoginScreen()),
    GoRoute(
      path: '/forgotpassword',
      builder: (context, state) => ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/registration',
      builder: (context, state) => RegistrationScreen(),
    ),
    GoRoute(
      path: '/pkiauth',
      builder: (context, state) => PkiAuthenticationScreen(),
    ),
    GoRoute(
      path: '/unlock',
      builder: ((context, state) => LockScreen()),
    ),
    GoRoute(
      path: '/homescreen',
      builder: (context, state) => HomeScreen(),
    )
  ],
);
