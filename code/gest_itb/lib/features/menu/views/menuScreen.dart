import 'package:flutter/material.dart';
import 'package:gest_itb/core/sharedModels/Usuario';
import 'package:gest_itb/features/attendanceViewer/views/screens/attendanceViewerScreen.dart';
import 'package:gest_itb/features/studentAttendance/views/screens/studentAttendanceScreen.dart';

class MenuScreen extends StatelessWidget {
  final Usuario usuario;

  const MenuScreen({Key? key, required this.usuario}) : super(key: key);

  // view model

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Menú Principal'), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
        children: [
          // show a greeting using the passed usuario
          Text(
            'Bienvenido, ${usuario.nombre}',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          if (!usuario.esProfesor) ...{
            const SizedBox(height: 24),
            _buildMenuButton(
              context,
              'Ver Faltas',
              Icons.home,
              () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => AttendanceViewerScreen(usuario: usuario),
                ),
              ),
            ),
          },
          if (usuario.esProfesor) ...{
            const SizedBox(height: 12),
            _buildMenuButton(
              context,
              'Pasar Asistencia',
              Icons.home,
              () => Navigator.of(context).push(
                MaterialPageRoute(
                  // Solo paso el usuario, la pantalla se encarga de su propio ViewModel
                  builder: (_) => AttendanceScreen(usuario: usuario),
                ),
              ),
            ),
          },

          const SizedBox(height: 12),
          _buildMenuButton(
            context,
            'Información Personal',
            Icons.info,
            () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Opción 3 seleccionada')),
            ),
          ),
          const SizedBox(height: 12),
          _buildMenuButton(
            context,
            'Opción 4',
            Icons.logout,
            () => ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Opción 4 seleccionada')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onPressed,
  ) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon),
      label: Text(title),
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        textStyle: const TextStyle(fontSize: 16),
      ),
    );
  }
}
