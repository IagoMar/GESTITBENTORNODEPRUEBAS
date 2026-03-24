import 'package:flutter/material.dart';
import 'package:gest_itb/core/constants/app.assets.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/core/theme/app_colors.dart';
// Importa tu ViewModel de verificación
import 'package:gest_itb/features/auth/viewModels/verifyEmailViewModel.dart';
// ¡No olvides importar la librería Pinput!
import 'package:pinput/pinput.dart';

class VerifyEmailScreen extends StatelessWidget {
  // Recibimos el email como argumento para mostrarlo en las instrucciones
  final Usuario usuario;


  const VerifyEmailScreen({super.key, required this.usuario});

  @override
  Widget build(BuildContext context) {
    // 1. Instanciamos el ViewModel (Si usas MultiProvider en main, usa context.watch)
    final VerifyEmailViewModel _viewModel = VerifyEmailViewModel();

    // 2. Definimos el estilo de las cajitas OTP (Pinput) para que coincida con ITB
    final defaultPinTheme = PinTheme(
      width: 60,  // Cajitas cuadradas perfectas
      height: 60,
      textStyle: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryBlue,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade50, // Fondo sutil como en los inputs
        borderRadius: BorderRadius.circular(12), // Redondeo de ITB
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
      ),
    );

    // Estilo cuando la cajita tiene el foco (Pulsada)
    final focusedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColors.primaryBlue, width: 2),
      ),
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColors.primaryBlue), // Botón de volver
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // --- RESTRICCIÓN WEB/TABLET DE 600PX ---
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 600, 
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const ImageIcon(
                      AssetImage(AppAsets.logoSinFondoITB),
                      color: AppColors.secundaryBlue,
                      size: 80,
                    ),
                    const SizedBox(height: 24.0),
                    const Text(
                      'Crear Cuenta',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    const Text(
                      'Casi hemos terminado',
                      style: TextStyle(
                        fontSize: 16,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 40.0),

                    // -- INSTRUCCIONES CON EL CORREO --
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(
                        'Introduce el código de 6 dígitos que te hemos enviado a:\n',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: Colors.grey.shade700, height: 1.5),
                      ),
                    ),
                    Text(
                      usuario.email,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.secundaryBlue),
                    ),
                    const SizedBox(height: 60.0),

                    // -- EL INPUT PINPUT (OTP) --
                    // LISTENABLE BUILDER: Escucha los cambios del ViewModel
                     ListenableBuilder(
                      listenable: _viewModel,
                      builder: (context, child) {
                        return Column(
                          children: [
                            // El Widget Pinput
                            Pinput(
                              length: 6, // 6 dígitos
                              defaultPinTheme: defaultPinTheme,
                              focusedPinTheme: focusedPinTheme,
                              enabled: !_viewModel.isLoading, // Se bloquea al cargar
                              
                              // EVENTO: Cuando el usuario rellena los 6 dígitos
                              onCompleted: (pin) async {
                                // Ocultar el teclado
                                FocusScope.of(context).unfocus();

                                // Llamada al ViewModel
                                final isVerified = await _viewModel.verifyCode(
                                  email: usuario.email, 
                                  code: pin,
                                );

                                // Seguridad de Flutter al usar await
                                if (!context.mounted) return;

                                // Navegación o manejo de errores
                                if (isVerified) {
                                  // Registro y verificación completados
                                 Navigator.of(context).pushReplacementNamed(
                                          AppRoutes.menu,
                                          arguments: usuario

                                          
                                          
                                        );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(_viewModel.errorMessage ?? 'Error al verificar'),
                                      backgroundColor: Colors.redAccent,
                                      duration: const Duration(seconds: 3),
                                    ),
                                  );
                                }
                              },
                            ),
                            
                            const SizedBox(height: 32.0),

                            // Feedback visual de carga o botón opcional de reenviar
                            _viewModel.isLoading 
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(color: AppColors.primaryBlue, strokeWidth: 3),
                                )
                              : TextButton(
                                  onPressed: () {
                                    // Aquí llamarías a _viewModel.resendCode()
                                  },
                                  child: const Text(
                                    '¿No has recibido el código? Reenviar',
                                    style: TextStyle(
                                      color: AppColors.primaryBlue,
                                      fontWeight: FontWeight.bold,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                          ],
                        );
                      },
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