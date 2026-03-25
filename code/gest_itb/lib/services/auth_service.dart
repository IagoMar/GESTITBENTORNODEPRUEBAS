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

  /// Verifica el código de 6 dígitos enviado al correo
  Future<bool> verifyOTP({required String email, required String token}) async {
    try {
      final AuthResponse res = await _supabase.auth.verifyOTP(
        type: OtpType.signup, // Le decimos que es un código de registro
        token: token,         // El código de 6 dígitos
        email: email,
      );
      
      // Si la sesión no es nula, el código era correcto y el usuario ya está logueado
      return res.session != null;
    } catch (e) {
      // Aquí puedes manejar el error si el código es incorrecto o ha caducado
      throw Exception('Código incorrecto o caducado');
    }
  }
  Future<void> resendOTP({required String email}) async {
    try {
      // Usamos el inicio de sesión por OTP como truco para reenviar el correo
      await _supabase.auth.signInWithOtp(
        email: email,
      );
    } catch (e) {
      throw Exception('Error al reenviar el código: $e');
    }
  }


  // Cerrar sesión
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }
}