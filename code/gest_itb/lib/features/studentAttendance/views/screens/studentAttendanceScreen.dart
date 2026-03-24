import 'package:flutter/material.dart';
import 'package:gest_itb/features/studentAttendance/views/screens/studentAttendanceListScreen.dart';
import 'package:provider/provider.dart';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/features/studentAttendance/viewModels/studentAttendanceVM.dart';
import 'package:gest_itb/core/theme/app_colors.dart';

class AttendanceScreen extends StatelessWidget {
  final Usuario usuario;

  const AttendanceScreen({Key? key, required this.usuario}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => StudentAttendanceVM()..cargarDatosDocente(usuario),
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FA), // Un blanco roto muy elegante
        appBar: AppBar(
          title: const Text('Asignaturas', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: false,
          iconTheme: const IconThemeData(color: Colors.black87),
        ),
        body: Consumer<StudentAttendanceVM>(
          builder: (context, vm, child) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator(strokeWidth: 2));
            }

            if (vm.teacher == null) {
              return _buildErrorState();
            }

            return CustomScrollView(
              slivers: [
                // Cabecera Sutil (Sustituye al InfoCard)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.primaryBlue.withOpacity(0.1),
                          radius: 25,
                          child: Text(
                            vm.teacher!.perfil.nombre[0].toUpperCase(),
                            style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
                          ),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Hola, ${vm.teacher!.perfil.nombre.split(' ')[0]}",
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            Text(
                              vm.teacher!.departamento,
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                // Título de sección
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                    child: Text(
                      "TUS GRUPOS HOY",
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: Colors.black38, letterSpacing: 1.2),
                    ),
                  ),
                ),

                // Lista de Clases Estilizada
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final clase = vm.teacher!.asignaturas[index];
                        return _buildClassCard(context, clase, vm);
                      },
                      childCount: vm.teacher!.asignaturas.length,
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildClassCard(BuildContext context, dynamic clase, StudentAttendanceVM vm) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        title: Text(
          clase.nombre,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Row(
            children: [
              _buildBadge(clase.grupo, AppColors.primaryBlue),
              const SizedBox(width: 8),
              _buildBadge("${clase.alumnos.length} Alumnos", Colors.grey.shade600),
            ],
          ),
        ),
        trailing: Container(
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.chevron_right, color: Colors.black45),
        ),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => ChangeNotifierProvider.value(
                value: vm,
                child: StudentListScreen(asignatura: clase),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildErrorState() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, color: Colors.redAccent, size: 40),
          SizedBox(height: 16),
          Text("No se encontraron datos del docente", style: TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}