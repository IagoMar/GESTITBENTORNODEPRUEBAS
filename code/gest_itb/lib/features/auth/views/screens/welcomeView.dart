import 'package:flutter/material.dart';
import 'package:gest_itb/core/constants/app.assets.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/theme/app_colors.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // El Center asegura que todo el bloque se quede en el medio del monitor
        child: Center(
          child: SingleChildScrollView(
            // --- CAJA DE RESTRICCIÓN PARA WEB/TABLET ---
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 600, // Límite máximo establecido a 600px
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // -- LOGO PRINCIPAL --
                    const ImageIcon(
                      AssetImage(AppAsets.logoSinFondoITB),
                      color: AppColors.secundaryBlue,
                      size: 140, // Un poco más grande al ser la pantalla de bienvenida
                    ),
                    
                    // Texto de bienvenida opcional (le da un toque más profesional)
                    const SizedBox(height: 24.0),
                    const Text(
                      'GestITB 2.0',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    
                    const SizedBox(height: 60.0),

                    // -- BOTÓN PRINCIPAL: INICIAR SESIÓN --
                    SizedBox(
                      width: double.infinity,
                      height: 55.0,
                      child: ElevatedButton(
                        onPressed: () {
                          // Navega a la pantalla de Login que ya tienes
                          Navigator.of(context).pushNamed(AppRoutes.login);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: Colors.white,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Iniciar Sesión',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 16.0),

                    // -- BOTÓN SECUNDARIO: REGISTRARSE --
                    SizedBox(
                      width: double.infinity,
                      height: 55.0,
                      child: OutlinedButton(
                        onPressed: () {
                          // Navega a la futura pantalla de registro
                          Navigator.of(context).pushNamed(AppRoutes.registerr);
                        },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.primaryBlue, // Color del texto
                          side: const BorderSide(
                            color: AppColors.primaryBlue, // Color del borde
                            width: 2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Registrarse',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}