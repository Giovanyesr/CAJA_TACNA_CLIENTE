import 'package:flutter/foundation.dart';

enum AuthState { loading, success, error, idle }

class AuthViewModel extends ChangeNotifier {
  AuthState _state = AuthState.idle;
  AuthState get state => _state;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Credenciales hardcodeadas para la entrega S9
  final String _validUser = "12345678";
  final String _validPass = "123456";

  Future<bool> login(String user, String pass) async {
    _state = AuthState.loading;
    notifyListeners();

    // Simulamos un delay de red
    await Future.delayed(const Duration(seconds: 1));

    // Ahora permite ingresar con cualquier contraseña, siempre que se ingrese un usuario/DNI
    if (user.isNotEmpty && pass.isNotEmpty) {
      _state = AuthState.success;
      _errorMessage = null;
      notifyListeners();
      return true;
    } else {
      _state = AuthState.error;
      _errorMessage = "Por favor, complete todos los campos";
      notifyListeners();
      return false;
    }
  }

  void resetState() {
    _state = AuthState.idle;
    _errorMessage = null;
    notifyListeners();
  }
}
