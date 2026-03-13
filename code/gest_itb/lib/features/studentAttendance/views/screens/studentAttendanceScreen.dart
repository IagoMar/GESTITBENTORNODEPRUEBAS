// vista de profesor para controlar las faltas de los alumnos
import 'package:flutter/material.dart';
import 'package:gest_itb/features/studentAttendance/views/screens/studentAttendanceListScreen.dart';
import 'package:provider/provider.dart';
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
    // 1. Inyectamos el Provider justo al entrar en la pantalla
    // Usamos el operador cascade (..) para cargar los datos del docente al momento
    return ChangeNotifierProvider(
      create: (_) => StudentAttendanceVM()..cargarDatosDocente(usuario),
      child: Scaffold(
        appBar: AppBar(title: const Text('Pasar Asistencia')),
        // 2. Usamos Consumer para escuchar los cambios del ViewModel
        body: Consumer<StudentAttendanceVM>(
          builder: (context, vm, child) {
            // Mientras carga, mostramos el indicador
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            // Si el servicio termina y no hay datos, evitamos el error de nulo
            if (vm.teacher == null) {
              return const Center(
                child: Text("No se encontraron datos del docente"),
              );
            }

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Mantengo el InfoCard con icon, title y subtitle
                InfoCard(
                  icon: Icons.person,
                  title: "Docente: ${vm.teacher!.perfil.nombre}",
                  subtitle: "Dpto: ${vm.teacher!.departamento}",
                ),
                const SizedBox(height: 20),

                // Mapeo de asignaturas manteniendo la lógica de Card/ListTile
                ...vm.teacher!.asignaturas.asMap().entries.map((entry) {
                  var clase = entry.value;
                  return Card(
                    child: ListTile(
                      title: Text(clase.nombre),
                      subtitle: Text(
                        "${clase.grupo} - ${clase.alumnos.length} alumnos",
                      ),
                      trailing: const Icon(Icons.arrow_forward),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => ChangeNotifierProvider.value(
                              value: Provider.of<StudentAttendanceVM>(
                                context,
                                listen: false,
                              ),
                              child: StudentListScreen(asignatura: clase),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
              ],
            );
          },
        ),
      ),
    );
  }
}
