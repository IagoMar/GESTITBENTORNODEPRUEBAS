import 'package:gest_itb/core/sharedModels/absence.dart';

// Clase usuario 
class Usuario {
  final int id; 
  final String nombre;
  final String email;
  final String password; // en un caso real, no almacenarías la contraseña en texto plano
  final bool esProfesor;  

  final List<Absence> faltas;

  Usuario({
    required this.id,
    required this.nombre,
    required this.email,
    required this.password,
    this.faltas = const [],
  }) : esProfesor = checkProfesor(email);
  
  // Getters & Setters
  String getNombre() {return nombre;}
  String getEmail() {return email;}
  String getPassword() {return password;}
  bool getEsProfesor() {return esProfesor;}
  
  /* // ejemplo de método de fábrica para crear desde un mapa JSON
  factory Usuario.fromJson(Map<String, dynamic> json) {
    return Usuario(
      id: json['id'] as String,
      nombre: json['nombre'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'email': email,
    };
  }
   */
}

// Comprueba si en el email hay mas de dos puntos lo que significa que es alumno y no profesor 
bool checkProfesor(String email) { 
  var numPuntos = 0;
  for (var i = 0; i < email.length; i++) {
    if (email[i] == '.') {
      numPuntos++;
    }
  }
  if (numPuntos > 2) {
    return false;
  } else {
    return true;
  }
}