import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/auth_viewmodel.dart';
import '../../ui/theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _cardController = TextEditingController();
  final _dniController = TextEditingController();
  final _passController = TextEditingController();
  
  bool _rememberCard = false;
  bool _rememberDni = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthViewModel>();
      if (auth.sesionActiva) Navigator.pushReplacementNamed(context, '/home');
    });
  }

  @override
  void dispose() {
    _cardController.dispose();
    _dniController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authViewModel = context.watch<AuthViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo de la carpeta img
                  Image.asset(
                    'img/logo_cajatacna.png',
                    height: 100,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.account_balance, size: 80, color: AppColors.primaryRed);
                    },
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    "Te damos la bienvenida",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Campo Número de Tarjeta
                  TextFormField(
                    controller: _cardController,
                    decoration: InputDecoration(
                      labelText: "Número de tarjeta",
                      prefixIcon: const Icon(Icons.credit_card),
                      suffixIcon: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.accentBlue),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: const Text(
                            "VISA",
                            style: TextStyle(
                              color: AppColors.accentBlue,
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberCard,
                        onChanged: (value) => setState(() => _rememberCard = value ?? false),
                        activeColor: AppColors.primaryRed,
                      ),
                      const Text("Recordar tarjeta", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  
                  // Campo DNI
                  TextFormField(
                    controller: _dniController,
                    decoration: const InputDecoration(
                      labelText: "DNI",
                      prefixIcon: Icon(Icons.badge),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: _rememberDni,
                        onChanged: (value) => setState(() => _rememberDni = value ?? false),
                        activeColor: AppColors.primaryRed,
                      ),
                      const Text("Recordar documento", style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  
                  // Campo Clave de Internet
                  TextFormField(
                    controller: _passController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Clave de internet",
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  if (authViewModel.state == AuthState.error)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        authViewModel.errorMessage ?? "Error",
                        style: const TextStyle(color: AppColors.primaryRed),
                      ),
                    ),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: authViewModel.state == AuthState.loading
                          ? null
                          : () async {
                              final success = await authViewModel.login(
                                _dniController.text.isEmpty ? _cardController.text : _dniController.text,
                                _passController.text,
                              );
                              if (success && context.mounted) {
                                Navigator.pushReplacementNamed(context, '/home');
                              }
                            },
                      child: authViewModel.state == AuthState.loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text("Ingresar"),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Olvidé mi clave",
                          style: TextStyle(color: AppColors.primaryRed, fontSize: 13),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text(
                          "Contáctanos",
                          style: TextStyle(color: AppColors.primaryRed, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
