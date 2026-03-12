import 'ra.dart';

class Absence {
  final String id;
  final DateTime fecha;
  final String asignatura;
  final RA ra;              
  final bool justificada;
  final String? observaciones;

  Absence({
    required this.id,
    required this.fecha,
    required this.asignatura,
    required this.ra,
    required this.justificada,
    this.observaciones,
  });
  

  String get fechaFormateada {
    return '${fecha.day}/${fecha.month}/${fecha.year}';
  }
}