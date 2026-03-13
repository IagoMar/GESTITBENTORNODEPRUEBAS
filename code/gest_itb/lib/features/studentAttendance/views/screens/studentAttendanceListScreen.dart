import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gest_itb/features/studentAttendance/models/teacher_model.dart';
import 'package:gest_itb/features/studentAttendance/viewModels/studentAttendanceVM.dart';

class StudentListScreen extends StatelessWidget {
  final Asignatura asignatura;

  const StudentListScreen({Key? key, required this.asignatura})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Escuchamos los cambios del ViewModel para redibujar iconos y estados de carga
    final vm = Provider.of<StudentAttendanceVM>(context);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(asignatura.nombre),
            Text(
              "Grupo: ${asignatura.grupo}",
              style: const TextStyle(fontSize: 12, color: Colors.white70),
            ),
          ],
        ),
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: asignatura.alumnos.length,
              itemBuilder: (context, index) {
                final alumno = asignatura.alumnos[index];
                // Obtenemos el estado actual del alumno desde el ViewModel
                final bool? estado = vm.registroAsistencia[alumno];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(alumno),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Botón de Presente
                        IconButton(
                          icon: Icon(
                            estado == true
                                ? Icons.check_circle
                                : Icons.check_circle_outline,
                            color: estado == true ? Colors.green : Colors.grey,
                          ),
                          onPressed: () => vm.marcarAsistencia(alumno, true),
                        ),
                        // Botón de Falta
                        IconButton(
                          icon: Icon(
                            estado == false
                                ? Icons.highlight_off
                                : Icons.highlight_off_outlined,
                            color: estado == false ? Colors.red : Colors.grey,
                          ),
                          onPressed: () => vm.marcarAsistencia(alumno, false),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        // Deshabilitamos el botón si está cargando o si no se ha marcado a todos los alumnos
        onPressed:
            (vm.isLoading ||
                vm.registroAsistencia.length < asignatura.alumnos.length)
            ? null
            : () async {
                await vm.finalizarLista(asignatura.nombre);

                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Asistencia guardada correctamente (Simulado)',
                      ),
                    ),
                  );
                  Navigator.pop(context);
                }
              },
        // Cambiamos el color si está deshabilitado
        backgroundColor:
            (vm.registroAsistencia.length < asignatura.alumnos.length)
            ? Colors.grey
            : null,
        label: vm.isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Text("Finalizar Lista"),
        icon: vm.isLoading ? null : const Icon(Icons.save),
      ),
    );
  }
}
