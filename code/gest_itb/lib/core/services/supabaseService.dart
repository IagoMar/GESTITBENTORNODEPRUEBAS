import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // 1. Creamos la instancia privada y única
  static final SupabaseService _instance = SupabaseService._internal();

  // 2. Constructor interno
  SupabaseService._internal();

  // 3. Factory para devolver siempre la misma instancia
  factory SupabaseService() => _instance;

  final _client = Supabase.instance.client;
  var _db;

  // Tus métodos aquí...
  Future<void> marcarAsistenciaMasiva({
  required String asignaturaId,
  required Map<String, bool> registroAsistencia, // Clave: alumnoId, Valor: esPresente
}) async {
  try {
    // 1. Preparamos los datos en el formato que espera Supabase (una lista de Maps)
    final List<Map<String, dynamic>> datosAInsertar = registroAsistencia.entries.map((entry) {
      return {
        'asignatura_id': asignaturaId,
        'alumno_id': entry.key,
        'fecha': DateTime.now().toIso8601String(),
        'presente': entry.value,
        'justificada': false, // Por defecto al crearla
      };
    }).toList();

    // 2. Insertamos en la tabla 'asistencias'
    
    await _db.from('asistencias').insert(datosAInsertar);
    
    print("Asistencia guardada con éxito");
  } catch (e) {
    print("Error al guardar asistencia: $e");
    rethrow; // Lanzamos el error para que el ViewModel lo capture
  }
}
}