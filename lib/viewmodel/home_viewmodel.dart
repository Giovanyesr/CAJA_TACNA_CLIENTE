import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  // Datos hardcodeados según S9
  final String _clientName = "Juan Pérez";
  final double _savingsBalance = 15250.80;
  final double _creditCardDebt = 450.00;

  String get clientName => _clientName;
  double get savingsBalance => _savingsBalance;
  double get creditCardDebt => _creditCardDebt;

  void logout() {
    // Lógica de cierre de sesión si fuera necesaria
    notifyListeners();
  }
}
