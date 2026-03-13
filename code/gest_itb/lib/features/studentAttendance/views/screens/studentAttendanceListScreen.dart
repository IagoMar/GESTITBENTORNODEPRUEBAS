import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:gest_itb/features/studentAttendance/models/teacher_model.dart';
import 'package:gest_itb/features/studentAttendance/viewModels/studentAttendanceVM.dart';
import 'package:gest_itb/core/theme/app_colors.dart';

class StudentListScreen extends StatelessWidget {
  final Asignatura asignatura;

  const StudentListScreen({Key? key, required this.asignatura})
    : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<StudentAttendanceVM>(context);
    final totalAlumnos = asignatura.alumnos.length;
    final marcados = vm.registroAsistencia.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Mismo fondo que la anterior
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              asignatura.nombre,
              style: const TextStyle(
                color: Colors.black87,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            Text(
              "Grupo: ${asignatura.grupo}",
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator(strokeWidth: 2))
          : Column(
              children: [
                // Barra de progreso sutil
                _buildProgressIndicator(marcados, totalAlumnos),

                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    itemCount: totalAlumnos,
                    itemBuilder: (context, index) {
                      final alumno = asignatura.alumnos[index];
                      final bool? estado = vm.registroAsistencia[alumno];

                      return _buildStudentCard(alumno, estado, vm);
                    },
                  ),
                ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: _buildFab(vm, context),
    );
  }

  Widget _buildProgressIndicator(int marcados, int total) {
    double progreso = total > 0 ? marcados / total : 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Progreso",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "$marcados / $total",
                style: const TextStyle(
                  color: AppColors.primaryBlue,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          LinearProgressIndicator(
            value: progreso,
            backgroundColor: Colors.grey.shade200,
            color: AppColors.primaryBlue,
            minHeight: 6,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  Widget _buildStudentCard(
    String alumno,
    bool? estado,
    StudentAttendanceVM vm,
  ) {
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: CircleAvatar(
          backgroundColor: Colors.grey.shade100,
          child: Text(
            alumno[0],
            style: const TextStyle(
              color: Colors.black54,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          alumno,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Botón Presente
            _buildStateButton(
              icon: Icons.check_rounded,
              isSelected: estado == true,
              activeColor: Colors.green,
              onTap: () => vm.marcarAsistencia(alumno, true),
            ),
            const SizedBox(width: 12),
            // Botón Falta
            _buildStateButton(
              icon: Icons.close_rounded,
              isSelected: estado == false,
              activeColor: Colors.redAccent,
              onTap: () => vm.marcarAsistencia(alumno, false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStateButton({
    required IconData icon,
    required bool isSelected,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? activeColor : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? activeColor : Colors.grey.shade200,
          ),
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : Colors.grey.shade400,
          size: 20,
        ),
      ),
    );
  }

  Widget _buildFab(StudentAttendanceVM vm, BuildContext context) {
    final bool completo =
        vm.registroAsistencia.length >= asignatura.alumnos.length;

    return FloatingActionButton.extended(
      onPressed: (!completo || vm.isLoading)
          ? null
          : () async {
              await vm.finalizarLista(asignatura.nombre);
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
      // Ajuste de colores para legibilidad
      backgroundColor: completo ? AppColors.primaryBlue : Colors.grey.shade200,
      foregroundColor: completo
          ? Colors.white
          : Colors.black38, // <--- Texto más oscuro cuando está deshabilitado
      elevation: completo ? 4 : 0,
      label: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: vm.isLoading
            ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Text(
                "Confirmar Asistencia",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
              ),
      ),
    );
  }
}
