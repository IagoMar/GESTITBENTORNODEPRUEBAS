import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:gest_itb/core/utils/utils.dart';

class Loginviewmodel extends ChangeNotifier {
  // Variables privadas Encapsuladas
  bool _isLoading = false;
  String? _errorMessage;

  Usuario createUser(String username, String password) {
    _isLoading = true;
    notifyListeners();
    String name = "";
    if (username.isNotEmpty && password.isNotEmpty) {
      name = username.split('.').first; // Extrae el nombre antes del '.'
      name = name.capitalize(); // Capitaliza el nombre
      // Simulación de creación de usuario
      return Usuario(
        id: 0,
        nombre: name,
        email: username,
        password: password,
      ); // Aquí se podría agregar lógica para determinar si es profesor o no
    } else {
      _errorMessage = "Usuario o contraseña vacíos";
      notifyListeners();
      throw Exception(_errorMessage);
    }
  }
}
