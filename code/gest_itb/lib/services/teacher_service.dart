import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:gest_itb/features/studentAttendance/models/teacher_model.dart';

class TeacherService {
  // Simulación de consulta a la base de datos
  Future<Map<String, dynamic>> getTeacherData(int userId) async {
    await Future.delayed(const Duration(milliseconds: 800));
    
    return {
      'departamento': 'Informática (DAM/ASIX)',
      'asignaturas': [
        {
          'nombre': 'Programación Dart',
          'grupo': 'DAM2A',
          //'alumnos': ['Iván Torres', 'Saray Varela', 'Iago Martínez', 'Iván Salamanca']
        },
        {
          'nombre': 'Bases de Datos',
          'grupo': 'DAM1B',
          //'alumnos': ['Alumno 1', 'Alumno 2', 'Alumno 3']
        }
      ]
    };
  }
}