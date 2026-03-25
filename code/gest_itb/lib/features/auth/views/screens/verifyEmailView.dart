import 'package:flutter/material.dart';
import 'package:gest_itb/core/constants/app.assets.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/sharedModels/Usuario.dart';
import 'package:gest_itb/core/theme/app_colors.dart';
import 'package:gest_itb/features/auth/viewModels/verifyEmailViewModel.dart';
import 'package:pinput/pinput.dart';

class VerifyEmailScreen extends StatefulWidget {
  final Usuario usuario;

  const VerifyEmailScreen({super.key, required this.usuario});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  // Instancia única del ViewModel protegida por el StatefulWidget
  final VerifyEmailViewModel _viewModel = VerifyEmailViewModel();

  @override
  void dispose() {
    _viewModel.dispose(); // Limpiamos memoria (y el Timer) al salir
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Definimos el estilo base de las cajitas
    final defaultPinTheme = PinTheme(
      width: 60,
      height: 60,
      textStyle: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryBlue,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300, width: 1.5),
      ),
    );

    // Estilo cuando la cajita está seleccionada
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
        iconTheme: const IconThemeData(color: AppColors.primaryBlue),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600), // Límite web/tablet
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
                        color: AppColors.primaryBlue
                      ),
                    ),
                    const SizedBox(height: 12.0),
                    
                    const SizedBox(height: 40.0),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12.0),
                      child: Text(
                        'Introduce el código de 6 dígitos que te hemos enviado a:\n',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16, 
                          color: Colors.grey.shade700, 
                          height: 1.5
                        ),
                      ),
                    ),
                    Text(
                      widget.usuario.email,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 16, 
                        fontWeight: FontWeight.bold, 
                        color: AppColors.secundaryBlue
                      ),
                    ),
                    const SizedBox(height: 60.0),

                    // LISTENABLE BUILDER: Escucha los cambios del ViewModel (Cargas y Timer)
                    ListenableBuilder(
                      listenable: _viewModel,
                      builder: (context, child) {
                        return Column(
                          children: [
                            // --- INPUT OTP (PINPUT) ---
                            Pinput(
                              length: 6,
                              defaultPinTheme: defaultPinTheme,
                              focusedPinTheme: focusedPinTheme,
                              enabled: !_viewModel.isLoading,
                              onCompleted: (pin) async {
                                FocusScope.of(context).unfocus();

                                final isVerified = await _viewModel.verifyCode(
                                  email: widget.usuario.email,
                                  code: pin,
                                );

                                if (!mounted) return;

                                if (isVerified) {
                                  Navigator.of(context).pushReplacementNamed(
                                    AppRoutes.menu,
                                    arguments: widget.usuario,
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

                            // --- BOTÓN DE REENVIAR / TEMPORIZADOR ---
                            _viewModel.isLoading 
                              ? const SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    color: AppColors.primaryBlue, 
                                    strokeWidth: 3
                                  ),
                                )
                              : TextButton(
                                  // Se desactiva pasándole 'null' si canResend es falso
                                  onPressed: _viewModel.canResend 
                                    ? () async {
                                        FocusScope.of(context).unfocus();
                                        
                                        await _viewModel.resendOTP(email: widget.usuario.email); 

                                        if (!mounted) return;

                                        if (_viewModel.errorMessage != null) {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            SnackBar(
                                              content: Text(_viewModel.errorMessage!),
                                              backgroundColor: Colors.redAccent,
                                              duration: const Duration(seconds: 3),
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context).showSnackBar(
                                            const SnackBar(
                                              content: Text('¡Código reenviado! Revisa tu bandeja de entrada.'),
                                              backgroundColor: Colors.green,
                                              duration: Duration(seconds: 3),
                                            ),
                                          );
                                        }
                                      }
                                    : null,
                                  
                                  child: Text(
                                    _viewModel.cooldownSeconds > 0
                                        ? 'Reenviar de nuevo en ${_viewModel.cooldownSeconds}s'
                                        : '¿No has recibido el código? Reenviar',
                                    style: TextStyle(
                                      color: _viewModel.canResend ? AppColors.primaryBlue : Colors.grey,
                                      fontWeight: FontWeight.bold,
                                      decoration: _viewModel.canResend 
                                          ? TextDecoration.underline 
                                          : TextDecoration.none,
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