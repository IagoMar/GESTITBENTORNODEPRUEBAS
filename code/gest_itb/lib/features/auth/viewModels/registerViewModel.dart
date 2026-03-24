import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/services/auth_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class RegisterViewModel extends ChangeNotifier {
  // Servicio instanciado como final siguiendo la inmutabilidad por defecto
  final AuthService _authService = AuthService();

  // Estados privados
  bool _isLoading = false;
  String? _errorMessage;

  // Getters públicos
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Regla ITB: Parámetros nombrados obligatorios
  void _setLoading({required bool value}) {
    _isLoading = value;
    notifyListeners();
  }

  /// Registra un nuevo usuario en Supabase
  Future<bool> register({
    required String email,
    required String password,
  }) async {
    _setLoading(value: true);
    _errorMessage = null;

    try {
      // Llamada al servicio externo (La Comunicación)
      await _authService.signUpWithEmail(email, password);
      
      _setLoading(value: false);
      return true; // Registro exitoso
      
    } on AuthException catch (e) {
      // Errores específicos de Supabase (ej. el correo ya existe)
      _errorMessage = e.message;
    } catch (e) {
      // Cualquier otro error
      _errorMessage = 'Error inesperado: $e';
    }

    _setLoading(value: false);
    return false; // Registro fallido
  }

  /// Crea la entidad Usuario para poder navegar al Menú
  Usuario createUser({
    required String email,
    required String password,
  }) {
    // Generamos un nombre temporal a partir del correo
    final String nombreTemporal = email.split('@').first;
    
    return Usuario(
      id: 0, 
      nombre: nombreTemporal, 
      email: email, 
      password: password,
    );
  }
    // Crear usuario
  Usuario createUserr(String email, String password) {
    return Usuario(id: 0, nombre: '', email: email, password: password);
  }

}