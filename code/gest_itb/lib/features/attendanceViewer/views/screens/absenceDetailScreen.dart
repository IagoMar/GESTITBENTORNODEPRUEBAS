import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/absence.dart';
// Si tu modelo sigue llamándose Falta dentro del archivo absence.dart, 
// cambia "Absence" por "Falta" en el código de abajo.

class AbsenceDetailScreen extends StatelessWidget {
  final Absence absence;

  const AbsenceDetailScreen({Key? key, required this.absence}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final fechaFormateada = '${absence.fecha.day}/${absence.fecha.month}/${absence.fecha.year}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle de la Falta'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- CABECERA DE ESTADO ---
            Center(
              child: Column(
                children: [
                  Icon(
                    absence.justificada ? Icons.check_circle : Icons.cancel,
                    color: absence.justificada ? Colors.green : Colors.red,
                    size: 100,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    absence.justificada ? 'Falta Justificada' : 'Falta Sin Justificar',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: absence.justificada ? Colors.green : Colors.red,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // --- TARJETA DE DETALLES ---
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _construirFilaDetalle(Icons.book, 'Asignatura', absence.asignatura),
                    const Divider(),
                    // ¡NUEVO! Aquí mostramos el RA al que pertenece la falta
                    _construirFilaDetalle(
                      Icons.flag, 
                      'Resultado de Aprendizaje (RA)', 
                      'RA ${absence.ra.numero}: ${absence.ra.descripcion}'
                    ),
                    const Divider(),
                    _construirFilaDetalle(Icons.calendar_today, 'Fecha', fechaFormateada),
                    const Divider(),
                    _construirFilaDetalle(
                      Icons.comment, 
                      'Observaciones', 
                      (absence.observaciones != null && absence.observaciones!.isNotEmpty) 
                          ? absence.observaciones! 
                          : 'No hay observaciones registradas.',
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(),

            // --- BOTÓN DE JUSTIFICAR ---
            if (!absence.justificada)
              SizedBox(
                width: double.infinity, 
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Abriendo selector de imágenes...')),
                    );
                  },
                  icon: const Icon(Icons.upload_file),
                  label: const Text('Subir Justificante Médico', style: TextStyle(fontSize: 16)),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para las filas
  Widget _construirFilaDetalle(IconData icono, String titulo, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icono, color: Colors.blueGrey, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  titulo,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  valor,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}