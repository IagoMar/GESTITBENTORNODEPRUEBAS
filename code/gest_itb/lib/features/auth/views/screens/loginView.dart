import 'package:flutter/material.dart';
import 'package:gest_itb/core/constants/app.assets.dart';
import 'package:gest_itb/core/routing/Routes';
import 'package:gest_itb/core/theme/app_colors.dart';
import 'package:gest_itb/features/auth/viewModels/loginViewModel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Instancia ÚNICA del ViewModel para esta pantalla
  final Loginviewmodel _viewModel = Loginviewmodel();

  @override
  void dispose() {
    _userController.dispose();
    _passwordController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        // El Center es clave para que en la web la caja se quede en el medio
        child: Center(
          child: SingleChildScrollView(
            // --- AQUÍ ESTÁ LA RESTRICCIÓN PARA WEB/DESKTOP ---
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 600, // Nunca será más ancho que esto
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Form(
                  // LISTENABLE BUILDER: Escucha los cambios del ViewModel
                  child: ListenableBuilder(
                    listenable: _viewModel,
                    builder: (context, child) {
                      return Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 20.0),
                          const ImageIcon(
                            AssetImage(
                              AppAsets.logoSinFondoITB,
                            ), // Asegúrate de que AppAssets esté bien escrito
                            color: AppColors.secundaryBlue,
                            size: 80,
                          ),
                          const SizedBox(height: 40.0),

                          // -- INPUT USUARIO --
                          TextFormField(
                            controller: _userController,
                            enabled: !_viewModel.isLoading, // Se bloquea si está cargando
                            style: const TextStyle(fontSize: 16),
                            decoration: InputDecoration(
                              labelText: 'Usuario',
                              labelStyle: const TextStyle(color: Colors.grey),
                              floatingLabelStyle: const TextStyle(
                                color: AppColors.secundaryBlue,
                              ),
                              prefixIcon: const Icon(
                                Icons.person_outline,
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
                            enabled: !_viewModel.isLoading, // Se bloquea si está cargando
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
                          const SizedBox(height: 24.0),

                          // -- BOTÓN DE INICIO DE SESIÓN --
                          SizedBox(
                            width: double.infinity,
                            height: 55.0,
                            child: ElevatedButton(
                              onPressed: _viewModel.isLoading
                                  ? null
                                  : () async {
                                      // Ocultar el teclado al pulsar el botón
                                      FocusScope.of(context).unfocus();

                                      final username = _userController.text;
                                      final password = _passwordController.text;

                                      final loginExitoso = await _viewModel.login(
                                        username,
                                        password,
                                      );

                                      if (!context.mounted) return;

                                      if (loginExitoso) {
                                        final usuario = _viewModel.createUser(
                                          username,
                                          password,
                                        );
                                        Navigator.of(context).pushReplacementNamed(
                                          AppRoutes.menu,
                                          arguments: usuario,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              _viewModel.errorMessage ??
                                                  'Usuario o contraseña incorrectos',
                                            ),
                                            backgroundColor: Colors.redAccent,
                                            duration: const Duration(seconds: 3),
                                          ),
                                        );
                                      }
                                    },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.primaryBlue,
                                disabledBackgroundColor: AppColors.primaryBlue.withOpacity(0.6), // Color cuando está desactivado
                                foregroundColor: Colors.white,
                                elevation: _viewModel.isLoading ? 0 : 4,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              // El hijo cambia dependiendo de si está cargando o no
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
                                      'Iniciar Sesión',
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