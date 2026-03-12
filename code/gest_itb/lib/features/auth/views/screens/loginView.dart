// vista de login

import 'package:flutter/material.dart';
import 'package:gest_itb/core/constants/app.assets.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/theme/app_colors.dart';
import 'package:gest_itb/core/routing/appRouter.dart';
import 'package:gest_itb/features/auth/viewModels/loginViewModel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    // 1. Scaffold (Sin const porque el estado cambiará al escribir)
    return Scaffold(
      backgroundColor: const Color.fromARGB(
        255,
        255,
        255,
        255,
      ), // Aquí irá tu AppColors.primaryBackground
      // 2. SafeArea
      body: SafeArea(
        // 3. Center
        child: Center(
          // 4. SingleChildScrollView
          child: SingleChildScrollView(
            // 5. Padding (Usamos const porque los 24px no cambian)
            child: Padding(
              padding: const EdgeInsets.all(24.0),

              // 6. Form (El contenedor lógico de Google para inputs)
              child: Form(
                // Aquí irá una "Key" más adelante para controlar las validaciones

                // 7. Column (Para apilar logo, inputs y botón)
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // -- ESPACIO Y LOGO --
                    const SizedBox(height: 20.0),
                    // Image.asset(AppAssets.logoItb),
                    const ImageIcon(
                      AssetImage(AppAsets.logoSinFondoITB),
                      color: AppColors.secundaryBlue,
                      size: 80,
                    ),
                    const SizedBox(height: 40.0),

                    // -- INPUT USUARIO --
                    TextFormField(
                      controller:
                          _userController, // Controlador para obtener el texto ingresado
                      style: const TextStyle(
                        fontSize: 16,
                      ), // Texto de entrada un poco más claro
                      decoration: InputDecoration(
                        labelText: 'Usuario',
                        labelStyle: const TextStyle(color: Colors.grey),
                        floatingLabelStyle: const TextStyle(
                          color: AppColors.secundaryBlue,
                        ), // Color al subir
                        // Icono con color corporativo
                        prefixIcon: const Icon(
                          Icons
                              .person_outline, // Versión outline queda más moderna
                          color: AppColors.secundaryBlue,
                        ),

                        // Borde cuando NO está seleccionado
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.5,
                          ),
                        ),

                        // Borde cuando SÍ está seleccionado (Focus)
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.secundaryBlue,
                            width: 2,
                          ),
                        ),

                        // Fondo sutil para que resalte sobre el blanco
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                    ),

                    const SizedBox(height: 20.0),

                    // -- INPUT CONTRASEÑA --
                    TextFormField(
                      controller:
                          _passwordController, // Controlador para obtener el texto ingresado
                      obscureText: true,
                      style: const TextStyle(fontSize: 16),
                      decoration: InputDecoration(
                        labelText: 'Contraseña',
                        labelStyle: const TextStyle(color: Colors.grey),
                        floatingLabelStyle: const TextStyle(
                          color: AppColors.secundaryBlue,
                        ),

                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          color: AppColors.secundaryBlue,
                        ),

                        // Botón para ver/ocultar contraseña (típico de un login pro)
                        suffixIcon: IconButton(
                          icon: const Icon(
                            Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            // Aquí cambiarás el estado en el ViewModel para mostrar la contraseña
                          },
                        ),

                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.grey.shade300,
                            width: 1.5,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: AppColors.secundaryBlue,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                    ),
                    const SizedBox(height: 24.0),
                    SizedBox(
                      width: double.infinity,
                      height:
                          55.0, // Un poco más alto para que sea más fácil de pulsar
                      child: ElevatedButton(
                        onPressed: () {
                          try {
                            // Extraemos los valores de los TextEditingController
                            final username = _userController.text;
                            final password = _passwordController.text;

                            // Creamos el usuario desde el ViewModel
                            final usuario = Loginviewmodel().createUser(
                              username,
                              password,
                            );

                            // Navegamos a la pantalla menú usando AppRouter
                            Navigator.of(
                              context,
                            ).pushNamed(AppRoutes.menu, arguments: usuario);
                          } catch (e) {
                            // Mostrar error si está vacío
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.toString())),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors
                              .primaryBlue, // El color corporativo de ITB
                          foregroundColor: Colors.white, // Color del texto
                          elevation: 4, // Sombra para dar profundidad
                          shadowColor: AppColors.primaryBlue.withOpacity(0.4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              12,
                            ), // Bordes más modernos (suaves)
                          ),
                          // Efecto visual al mantener pulsado
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        child: const Text(
                          'Iniciar Sesión',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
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
