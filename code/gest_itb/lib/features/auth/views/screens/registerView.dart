import 'package:flutter/material.dart';
import 'package:gest_itb/core/constants/app.assets.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/theme/app_colors.dart';
// Importamos tu nuevo ViewModel
import 'package:gest_itb/features/auth/viewModels/registerViewModel.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  // 1. Instanciamos el ViewModel
  final RegisterViewModel _viewModel = RegisterViewModel();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    // 2. Limpiamos el ViewModel de la memoria
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
              constraints: const BoxConstraints(maxWidth: 600),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24.0,
                  vertical: 12.0,
                ),
                child: Form(
                  // 3. LISTENABLE BUILDER: Escucha los cambios de estado (ej. isLoading)
                  child: ListenableBuilder(
                    listenable: _viewModel,
                    builder: (context, child) {
                      return Column(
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
                          const SizedBox(height: 40.0),

                          // -- INPUT CORREO ELECTRÓNICO --
                          TextFormField(
                            controller: _emailController,
                            enabled: !_viewModel
                                .isLoading, // Se bloquea si está cargando
                            keyboardType: TextInputType.emailAddress,
                            style: const TextStyle(fontSize: 16),
                            decoration: InputDecoration(
                              labelText: 'Correo electrónico',
                              labelStyle: const TextStyle(color: Colors.grey),
                              floatingLabelStyle: const TextStyle(
                                color: AppColors.secundaryBlue,
                              ),
                              prefixIcon: const Icon(
                                Icons.email_outlined,
                                color: AppColors.secundaryBlue,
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
                          const SizedBox(height: 20.0),

                          // -- INPUT CONTRASEÑA --
                          TextFormField(
                            controller: _passwordController,
                            obscureText: true,
                            enabled: !_viewModel.isLoading,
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
                              suffixIcon: IconButton(
                                icon: const Icon(
                                  Icons.visibility_off,
                                  color: Colors.grey,
                                ),
                                onPressed: () {},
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
                          const SizedBox(height: 20.0),

                          // -- INPUT CONFIRMAR CONTRASEÑA --
                          TextFormField(
                            controller: _confirmPasswordController,
                            obscureText: true,
                            enabled: !_viewModel.isLoading,
                            style: const TextStyle(fontSize: 16),
                            decoration: InputDecoration(
                              labelText: 'Confirmar Contraseña',
                              labelStyle: const TextStyle(color: Colors.grey),
                              floatingLabelStyle: const TextStyle(
                                color: AppColors.secundaryBlue,
                              ),
                              prefixIcon: const Icon(
                                Icons.lock_reset_outlined,
                                color: AppColors.secundaryBlue,
                              ),
                              suffixIcon: IconButton(
                                icon: const Icon(
                                  Icons.visibility_off,
                                  color: Colors.grey,
                                ),
                                onPressed: () {},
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
                          const SizedBox(height: 32.0),

                          // -- BOTÓN DE REGISTRARSE --
                          SizedBox(
                            width: double.infinity,
                            height: 55.0,
                            child: ElevatedButton(
                              // 4. Lógica de bloqueo mientras carga
                              onPressed: _viewModel.isLoading
                                  ? null
                                  : () async {
                                      FocusScope.of(context).unfocus();

                                      final email = _emailController.text
                                          .trim();
                                      final password = _passwordController.text;
                                      final confirmPassword =
                                          _confirmPasswordController.text;

                                      // Validación visual (Pertenece a la vista)
                                      if (password != confirmPassword) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Las contraseñas no coinciden',
                                            ),
                                            backgroundColor: Colors.redAccent,
                                            duration: Duration(seconds: 3),
                                          ),
                                        );
                                        return;
                                      }

                                      if (email.isEmpty || password.isEmpty) {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Por favor, rellena todos los campos',
                                            ),
                                            backgroundColor: Colors.orange,
                                            duration: Duration(seconds: 3),
                                          ),
                                        );
                                        return;
                                      }

                                      // 5. LLAMADA AL VIEWMODEL (Usando parámetros nombrados obligatorios)
                                      final registroExitoso = await _viewModel
                                          .register(
                                            email: email,
                                            password: password,
                                          );

                                      // Seguridad de Flutter al usar await
                                      if (!context.mounted) return;

                                      // 6. Navegación basada en el resultado
                                      // 6. Navegación basada en el resultado
                                      if (registroExitoso) {
                                       final usuario = _viewModel.createUser(
                                          email: email,
                                          password: password,
                                        );

                                        // En lugar de ir al menú, vamos a la pantalla de verificación
                                        // pasándole el correo para saber a quién verificar
                                        Navigator.of(
                                          context,
                                        ).pushReplacementNamed(
                                          AppRoutes
                                              .verifyEmail, // Tendrás que añadir esta ruta en tu AppRoutes
                                          arguments: usuario,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              _viewModel.errorMessage ??
                                                  'Error al registrarse',
                                            ),
                                            backgroundColor: Colors.redAccent,
                                            duration: const Duration(
                                              seconds: 3,
                                            ),
                                          ),
                                        );
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                                disabledBackgroundColor: AppColors.primaryBlue
                                    .withOpacity(0.6),
                                foregroundColor: Colors.white,
                                elevation: _viewModel.isLoading ? 0 : 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              // 7. Feedback visual de carga
                              child: _viewModel.isLoading
                                  ? const SizedBox(
                                      height: 24,
                                      width: 24,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 3,
                                      ),
                                    )
                                  : const Text(
                                      'Registrarse',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
