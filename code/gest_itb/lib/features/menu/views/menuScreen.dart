import 'package:flutter/material.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/core/theme/app_colors.dart'; // Asegúrate de tener tus colores aquí

class MenuScreen extends StatelessWidget {
  final Usuario usuario;

  const MenuScreen({super.key, required this.usuario});
  @override
  Widget build(BuildContext context) {
    // Aplicamos la mayúscula al nombre
    final String nombreFormateado = usuario.nombre.isNotEmpty
        ? "${usuario.nombre[0].toUpperCase()}${usuario.nombre.substring(1).toLowerCase()}"
        : "Usuario";

    return Scaffold(
      backgroundColor: Colors
          .grey
          .shade50, // Fondo gris muy suave para que resalten las cards
      appBar: AppBar(
        title: const Text(
          'Gest ITB',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // 1. HEADER DE BIENVENIDA
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24.0),
            decoration: const BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bienvenido de nuevo,',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  nombreFormateado,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Chip(
                  label: Text(usuario.esProfesor ? 'Profesor' : 'Estudiante'),
                  backgroundColor: AppColors.secundaryBlue.withOpacity(0.3),
                  labelStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // 2. LISTA DE OPCIONES
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20.0),
              children: [
                if (!usuario.esProfesor)
                  _buildMenuCard(
                    context,
                    'Ver Mis Faltas',
                    'Consulta tu asistencia y justificaciones',
                    Icons.calendar_month_outlined,
                    AppColors.primaryBlue,
                    () => Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.student, arguments: usuario),
                  ),

                if (usuario.esProfesor)
                  _buildMenuCard(
                    context,
                    'Pasar Asistencia',
                    'Control de faltas de tus alumnos',
                    Icons.fact_check_outlined,
                    Colors.orange.shade700,
                    () => Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.teacher, arguments: usuario),
                  ),

                _buildMenuCard(
                  context,
                  'Información Personal',
                  'Edita tu perfil y datos de contacto',
                  Icons.person_outline,
                  Colors.green.shade600,
                  () => {},
                ),

                const SizedBox(height: 20),
                const Divider(),

                // Botón de salir más discreto o diferente
                _buildMenuCard(
                  context,
                  'Cerrar Sesión',
                  'Salir de la aplicación de forma segura',
                  Icons.logout_rounded,
                  Colors.red.shade400,
                  () => Navigator.of(
                    context,
                  ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget auxiliar para crear las tarjetas del menú
  Widget _buildMenuCard(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 10,
        ),
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 30),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }
}
