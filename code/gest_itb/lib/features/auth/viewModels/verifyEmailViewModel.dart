import 'dart:async'; 
import 'package:flutter/material.dart';
import 'package:gest_itb/services/auth_service.dart';

class VerifyEmailViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
 // el temporizador para el cooldawn de 1 minuto para el reenvio de código
  int _cooldownSeconds = 0;
  Timer? _timer;

  bool get canResend => !_isLoading && _cooldownSeconds == 0;

  int get cooldownSeconds => _cooldownSeconds;

  @override
  void dispose() {
    // para evitar fugas de memoria (Memory Leaks).
    _timer?.cancel();
    super.dispose();
  }

  Future<bool> verifyCode({required String email, required String code}) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final isSuccess = await _authService.verifyOTP(email: email, token: code);
      _isLoading = false;
      notifyListeners();
      return isSuccess;
    } catch (e) {
      _errorMessage = "El código no es válido. Inténtalo de nuevo.";
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }
Future<void> resendOTP({required String email}) async {
    // Doble seguridad: Si no puede reenviar, salimos de la función
    if (!canResend) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.resendOTP(email: email);
      _isLoading = false;
      _startCooldown(); // <-- INICIAMOS EL RELOJ TRAS EL ÉXITO
      notifyListeners(); 
    } catch (e) {
      _errorMessage = 'Error al reenviar el código. Inténtalo de nuevo más tarde.';
      _isLoading = false; 
      _startCooldown(); // Supabase te bloquea por 1 min si hay error de SPAM, así que bloqueamos la UI también
      notifyListeners();
    }
  }

  // --- LÓGICA DEL TEMPORIZADOR ---
  void _startCooldown() {
    _cooldownSeconds = 60; // 1 minuto
    _timer?.cancel(); // Por si acaso había otro corriendo
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_cooldownSeconds > 0) {
        _cooldownSeconds--;
        notifyListeners(); // Avisamos a la pantalla CADA SEGUNDO para que actualice el número
      } else {
        _timer?.cancel();
      }
    });
  }
}