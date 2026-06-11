import 'package:flutter/foundation.dart';
import '../services/api_service.dart';

class HomeViewModel extends ChangeNotifier {
  final SupabaseService _api;

  HomeViewModel(this._api);

  String _clientName = '';
  double _savingsBalance = 0.0;
  double _creditCardDebt = 0.0;
  List<Map<String, dynamic>> _cuentas = [];
  List<Map<String, dynamic>> _tarjetas = [];
  bool _loading = false;

  String get clientName => _clientName;
  double get savingsBalance => _savingsBalance;
  double get creditCardDebt => _creditCardDebt;
  List<Map<String, dynamic>> get cuentas => _cuentas;
  List<Map<String, dynamic>> get tarjetas => _tarjetas;
  bool get loading => _loading;

  Future<void> loadDashboard() async {
    _loading = true;
    notifyListeners();

    try {
      final data = await _api.getDashboard();
      _clientName = data['nombre'] as String? ?? '';

      _cuentas = (data['cuentas_ahorro'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          [];
      if (_cuentas.isNotEmpty) {
        _savingsBalance = (_cuentas[0]['saldo'] as num?)?.toDouble() ?? 0.0;
      }

      _tarjetas = (data['tarjetas_credito'] as List<dynamic>?)
              ?.map((e) => Map<String, dynamic>.from(e as Map))
              .toList() ??
          [];
      if (_tarjetas.isNotEmpty) {
        _creditCardDebt = (_tarjetas[0]['saldo_deuda'] as num?)?.toDouble() ?? 0.0;
      }
    } catch (_) {
      _clientName = '';
      _savingsBalance = 0.0;
      _creditCardDebt = 0.0;
      _cuentas = [];
      _tarjetas = [];
    }

    _loading = false;
    notifyListeners();
  }
}
