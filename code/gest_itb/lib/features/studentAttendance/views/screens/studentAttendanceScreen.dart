// vista de profesor para controlar las faltas de los alumnos
import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:provider/provider.dart';
import 'package:gest_itb/features/studentAttendance/viewModels/studentAttendanceVM.dart';
import 'package:gest_itb/core/sharedWidgets/info_card.dart';

class AttendanceScreen extends StatelessWidget {
  final Usuario usuario;

  const AttendanceScreen({Key? key, required this.usuario}) : super(key: key);

  // view model
  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<StudentAttendanceVM>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Asistencia Docente')),
      body: vm.isLoading 
        ? const Center(child: CircularProgressIndicator())
        : ListView(
            padding: const EdgeInsets.all(16),
            // Si no hay datos del docente, mostramos un mensaje
            children: [
              if (vm.teacher != null)
                InfoCard(
                  icon: Icons.person,
                  title: "Docente: ${vm.teacher!.perfil.nombre}",
                  subtitle: "Dpto: ${vm.teacher!.departamento}",
                ),
              const SizedBox(height: 20),
              ...vm.teacher!.asignaturas.asMap().entries.map((entry) {
                var clase = entry.value;
                return Card(
                  child: ListTile(
                    title: Text(clase.nombre),
                    //subtitle: Text("${clase.grupo} - ${clase.alumnos.length} alumnos"),
                    trailing: const Icon(Icons.arrow_forward),
                    onTap: () {
                      // Acción para pasar lista
                    },
                  ),
                );
              }),
            ],
          ),
    );
  }
}