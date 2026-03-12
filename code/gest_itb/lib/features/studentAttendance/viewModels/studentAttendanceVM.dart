// VM control de faltas por parte del profesor
import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:gest_itb/services/teacher_service.dart';
import 'package:gest_itb/features/studentAttendance/models/teacher_model.dart';

class StudentAttendanceVM extends ChangeNotifier {
  final TeacherService _service = TeacherService();
  
  TeacherModel? _teacher;
  bool _isLoading = false;

  TeacherModel? get teacher => _teacher;
  bool get isLoading => _isLoading;

  Future<void> cargarDatosDocente(Usuario usuario) async {
    _isLoading = true;
    notifyListeners();

    try {
      final data = await _service.getTeacherData(usuario.id);
      
      List<Asignatura> listaClases = (data['clases'] as List).map((c) {
        return Asignatura(
          nombre: c['nombre'],
          grupo: c['grupo'],
          //alumnos: List<String>.from(c['alumnos']), // Garantiza mutabilidad
        );
      }).toList();

      _teacher = TeacherModel(
        perfil: usuario,
        departamento: data['departamento'],
        asignaturas: listaClases,
      );
    } catch (e) {
      debugPrint("Error en StudentAttendanceVM: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /*void removerAlumno(int claseIndex, String nombre) {
    _teacher?.asignaturas[claseIndex].alumnos.remove(nombre);
    notifyListeners();
  }*/
}