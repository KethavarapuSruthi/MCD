import 'package:go_router/go_router.dart';

import '../screens/forgot_password_screen.dart';
import '../screens/login_screen.dart';
import '../screens/registration_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [ 
    GoRoute(
      path: '/',
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      path: '/forgotpassword',
      builder: (context, state) => ForgotPasswordScreen(),
    ),
    GoRoute(
      path: '/registration',
      builder: (context, state) => RegistrationScreen(),
    )
  ]
);