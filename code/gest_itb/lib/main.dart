 import 'package:flutter/material.dart';
import 'package:gest_itb/core/routing/appRouter.dart';
import 'package:gest_itb/features/auth/views/screens/loginView.dart';
import 'package:gest_itb/features/auth/views/screens/welcomeView.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // 1. Aseguramos que los bindings de Flutter estén listos antes de inicializar cosas asíncronas
  WidgetsFlutterBinding.ensureInitialized();

  // 2. Inicializamos Supabase con tus credenciales
  // Recuerda reemplazar los textos con tu URL y tu Anon Key del panel de Supabase
  await Supabase.initialize(
    url: 'https://qbxwbprlffoaipdwpsna.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFieHdicHJsZmZvYWlwZHdwc25hIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzAxMzA5NjEsImV4cCI6MjA4NTcwNjk2MX0.2ouzkZFNnoDj4WywrB63efPM4v6TMNYj52v6Mwy6zV0',
  );

  // 3. Arrancamos la aplicación
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gest ITB',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      onGenerateRoute: AppRouter.generateRoute,
      // Dejamos tu LoginScreen por defecto. 
      // Más adelante, aquí pondremos el AuthGate para que detecte si ya hay un usuario activo.
      home: const WelcomeScreen(), 
    );
  }
}

