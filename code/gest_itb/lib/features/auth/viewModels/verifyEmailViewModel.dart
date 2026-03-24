import 'package:flutter/material.dart';
import 'package:gest_itb/services/auth_service.dart';

class VerifyEmailViewModel extends ChangeNotifier {
  final AuthService _authService = AuthService();

  bool _isLoading = false;
  String? _errorMessage;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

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
}