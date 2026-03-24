// VM control de faltas por parte del profesor
import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/services/teacher_service.dart';
import 'package:gest_itb/features/studentAttendance/models/teacher_model.dart';

class StudentAttendanceVM extends ChangeNotifier {
  final TeacherService _service = TeacherService();

  TeacherModel? _teacher;
  bool _isLoading = false;

  // Mapa para guardar la asistencia temporalmente en la pantalla
  // String: Nombre del alumno, bool: true (Presente) / false (Falta)
  final Map<String, bool> _registroAsistencia = {};

  TeacherModel? get teacher => _teacher;
  bool get isLoading => _isLoading;
  Map<String, bool> get registroAsistencia => _registroAsistencia;

  Future<void> cargarDatosDocente(Usuario usuario) async {
    _isLoading = true;
    notifyListeners();

    try {
      final data = await _service.getTeacherData(usuario.id);

      // 1. Verificación ultra-segura:
      // Si 'data' es nulo o 'data['asignaturas']' es nulo, usamos una lista vacía
      final rawAsignaturas = data != null && data['asignaturas'] != null
          ? data['asignaturas'] as List
          : [];

      // 2. Mapeo de la lista
      List<Asignatura> listaAsignaturas = rawAsignaturas.map((c) {
        return Asignatura(
          nombre: c['nombre'] ?? 'Sin nombre',
          grupo: c['grupo'] ?? 'Sin grupo',
          alumnos: c['alumnos'] != null ? List<String>.from(c['alumnos']) : [],
        );
      }).toList();

      // 3. Asignación al modelo
      _teacher = TeacherModel(
        perfil: usuario,
        departamento: (data['departamento'] ?? 'General'),
        asignaturas: listaAsignaturas,
      );

      if (listaAsignaturas.isEmpty) {
        debugPrint("Advertencia: El profesor no tiene asignaturas asignadas.");
      }
    } catch (e) {
      debugPrint("Error crítico en StudentAttendanceVM: $e");
      _teacher = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- MÉTODOS PARA PASAR LISTA ---

  void marcarAsistencia(String nombreAlumno, bool presente) {
    _registroAsistencia[nombreAlumno] = presente;
    notifyListeners();
  }

  Future<void> finalizarLista(String nombreAsignatura) async {
    _isLoading = true;
    notifyListeners();

    // Preparamos payload simulado para Supabase
    List<Map<String, dynamic>> registros = _registroAsistencia.entries.map((e) {
      return {
        'alumno': e.key,
        'asistencia': e.value ? 'Presente' : 'Falta',
        'fecha': DateTime.now().toIso8601String(),
      };
    }).toList();

    // Llamada al servicio (simulada)
    await _service.guardarAsistenciaBD(
      nombreAsignatura: nombreAsignatura,
      registros: registros,
    );

    _registroAsistencia.clear(); // Limpiamos el mapa para la siguiente vez
    _isLoading = false;
    notifyListeners();
  }

  // Si se necesita remover alumnos más adelante, el método sería así:
  void removerAlumno(int asignaturaIndex, String nombre) {
    _teacher?.asignaturas[asignaturaIndex].alumnos.remove(nombre);
    notifyListeners();
  }
}
