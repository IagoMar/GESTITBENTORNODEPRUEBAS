import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/services/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class Loginviewmodel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  // Función para llamar desde el botón de "Entrar"
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      await _authService.signInWithEmail(email, password);
      _setLoading(false);
      return true; // Login exitoso
    } on AuthException catch (e) {
      // Errores específicos de Supabase (ej. contraseña incorrecta)
      _errorMessage = e.message;
    } catch (e) {
      // Cualquier otro error
      _errorMessage = 'Error inesperado: $e';
    }

    _setLoading(false);
    return false; // Login fallido
  }

  // Crear usuario
  Usuario createUser(String email, String password) {
    return Usuario(id: 0, nombre: '', email: email, password: password);
  }
}
