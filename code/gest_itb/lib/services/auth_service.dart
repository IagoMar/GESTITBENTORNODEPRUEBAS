import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  // Obtenemos el cliente de Supabase que inicializamos en el main
  final SupabaseClient _supabase = Supabase.instance.client;

  // Saber si hay un usuario logueado actualmente
  User? get currentUser => _supabase.auth.currentUser;

  // Escuchar cambios de estado (cuando alguien hace login o logout)
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  // Iniciar sesión
  Future<AuthResponse> signInWithEmail(String email, String password) async {
    return await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Registrar nuevo usuario
  Future<AuthResponse> signUpWithEmail(String email, String password) async {
    return await _supabase.auth.signUp(
      email: email,
      password: password,
    );
  }

  // Cerrar sesión
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}