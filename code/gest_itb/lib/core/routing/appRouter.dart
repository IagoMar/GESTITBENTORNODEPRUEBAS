import 'package:flutter/material.dart';
import 'package:gest_itb/features/attendanceViewer/views/screens/attendanceViewerScreen.dart';
import 'package:gest_itb/features/auth/views/screens/loginView.dart';
import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:gest_itb/features/menu/views/menuScreen.dart';
import 'package:gest_itb/features/studentAttendance/views/screens/studentAttendanceScreen.dart';
import 'package:gest_itb/features/attendanceViewer/views/screens/attendanceViewerScreen.dart';
import 'package:gest_itb/core/routing/Routes';

class AppRouter {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case AppRoutes.teacher:
        final usuario = settings.arguments as Usuario;
        return MaterialPageRoute(
          builder: (_) => MenuScreen(usuario: usuario),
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

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("Ruta no encontrada"))),
        );
    }
  }
}
