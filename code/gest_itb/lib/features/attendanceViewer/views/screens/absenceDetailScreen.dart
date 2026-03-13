import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/absence.dart';

class AbsenceDetailScreen extends StatelessWidget {
  final Absence absence;

  const AbsenceDetailScreen({super.key, required this.absence});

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

            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _construirFilaDetalle(
                      icono: Icons.book, 
                      titulo: 'Asignatura', 
                      valor: absence.asignatura,
                    ),
                    const Divider(),
                    _construirFilaDetalle(
                      icono: Icons.flag, 
                      titulo: 'Resultado de Aprendizaje (RA)', 
                      valor: 'RA ${absence.ra.numero}: ${absence.ra.descripcion}',
                    ),
                    const Divider(),
                    _construirFilaDetalle(
                      icono: Icons.calendar_today, 
                      titulo: 'Fecha', 
                      valor: fechaFormateada,
                    ),
                    const Divider(),
                    _construirFilaDetalle(
                      icono: Icons.comment, 
                      titulo: 'Observaciones', 
                      valor: (absence.observaciones != null && absence.observaciones!.isNotEmpty) 
                          ? absence.observaciones! 
                          : 'No hay observaciones registradas.',
                    ),
                  ],
                ),
              ),
            ),
            
            const Spacer(),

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

  Widget _construirFilaDetalle({
    required IconData icono, 
    required String titulo, 
    required String valor,
  }) {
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