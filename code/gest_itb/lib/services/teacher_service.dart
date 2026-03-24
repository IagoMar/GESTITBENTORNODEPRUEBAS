import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/features/studentAttendance/models/teacher_model.dart';

class TeacherService {
  // Simulación de consulta a la base de datos
  Future<Map<String, dynamic>> getTeacherData(int userId) async {
    await Future.delayed(const Duration(milliseconds: 800));

    return {
      'departamento': 'Informática (DAM/ASIX)',
      'asignaturas': [
        {
          'nombre': 'Programación Python',
          'grupo': 'DAM2A',
          'alumnos': [
            'Iván Torres',
            'Saray Varela',
            'Iago Martínez',
            'Iván Salamanca',
            'Sergio Rodríguez',
            'Ángel García',
            'Jorge Fernández',
            'Pablo López',
          ],
        },
        {
          'nombre': 'Bases de Datos',
          'grupo': 'DAM1B',
          'alumnos': [
            'Alumno 1',
            'Alumno 2',
            'Alumno 3',
            'Alumno 4',
            'Alumno 5',
          ],
        },
      ],
    };
  }

  // Método para simular el guardado de la lista
  Future<bool> guardarAsistenciaBD({
    required String nombreAsignatura,
    required List<Map<String, dynamic>> registros,
  }) async {
    // Simulamos el tiempo de respuesta de la red
    await Future.delayed(const Duration(seconds: 1));

    // ESPACIO PARA SUPABASE (Más adelante)
    /*
    final response = await supabase
        .from('asistencia')
        .insert(registros);
    */

    print("--- Datos Guardados en Supabase (Simulado) ---");
    print("Asignatura: $nombreAsignatura | Registros: ${registros.length}");
    print("---------------------");

    return true; // Simulamos éxito
  }
}
