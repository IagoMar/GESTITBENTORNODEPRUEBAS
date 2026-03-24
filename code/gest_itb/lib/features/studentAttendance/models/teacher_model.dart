import 'package:gest_itb/core/sharedModels/Usuario.dart';

class TeacherModel {
  final Usuario perfil;
  // Quito el const para que la lista sea extensible
  List<Asignatura> asignaturas;
  final String departamento;

  TeacherModel({
    required this.perfil,
    this.asignaturas =
        const [], // Aquí el default puede ser const porque se sobreescribirá
    this.departamento = "General",
  });
}

class Asignatura {
  final String nombre;
  final String grupo;
  List<String> alumnos; // Mutable

  Asignatura({
    required this.nombre,
    required this.grupo,
    required this.alumnos,
  });
}
