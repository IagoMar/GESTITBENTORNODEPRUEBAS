import 'package:flutter/material.dart';
import 'package:gest_itb/features/attendanceViewer/views/screens/attendanceViewerScreen.dart';

import 'package:gest_itb/features/auth/views/screens/loginView.dart';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/features/auth/views/screens/registerView.dart';
import 'package:gest_itb/features/auth/views/screens/verifyEmailView.dart';
import 'package:gest_itb/features/auth/views/screens/welcomeView.dart';
import 'package:gest_itb/features/menu/views/menuScreen.dart';
import 'package:gest_itb/features/studentAttendance/views/screens/studentAttendanceScreen.dart';
import 'package:gest_itb/core/routing/Routes';

class AppRouter {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.menu:
        final usuario = settings.arguments as Usuario;
        return MaterialPageRoute(builder: (_) => MenuScreen(usuario: usuario));

      case AppRoutes.registerr:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case AppRoutes.verifyEmail:
        final usuario = settings.arguments as Usuario;
        return MaterialPageRoute(
          builder: (_) => VerifyEmailScreen(usuario: usuario),
        );

      case AppRoutes.student:
        final usuario = settings.arguments as Usuario;
        return MaterialPageRoute(
          builder: (_) => AttendanceViewerScreen(usuario: usuario),
        );

      case AppRoutes.teacher:
        final usuario = settings.arguments as Usuario;
        return MaterialPageRoute(
          builder: (_) => AttendanceScreen(usuario: usuario),
        );

      case AppRoutes.welcomeScreen:
        return MaterialPageRoute(builder: (_) => const WelcomeScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Ruta no encontrada"))),
        );
    }
  }
}
