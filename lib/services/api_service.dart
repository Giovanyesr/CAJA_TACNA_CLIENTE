import 'package:supabase_flutter/supabase_flutter.dart';

class ApiException implements Exception {
  final String message;
  ApiException(this.message);
  @override
  String toString() => message;
}

class SupabaseService {
  final SupabaseClient _client;
  SupabaseClient get client => _client;

  SupabaseService(this._client);

  String? get _userId => _client.auth.currentUser?.id;

  Future<Map<String, dynamic>> login(String identificador, String password) async {
    final email = await _client.rpc('get_email_by_identificador', params: {'p_identificador': identificador});
    if (email == null) throw ApiException('Credenciales inválidas');
    final response = await _client.auth.signInWithPassword(email: email as String, password: password);
    final user = response.user;
    if (user == null) throw ApiException('Error al autenticar');
    return {
      'token': response.session?.accessToken ?? '',
      'cliente': {
        'id': user.id,
        'dni': user.userMetadata?['dni'] as String? ?? '',
        'nombre': user.userMetadata?['full_name'] as String? ?? user.email ?? '',
      },
    };
  }

  Future<Map<String, dynamic>> getDashboard() async {
    if (_userId == null) throw ApiException('No hay sesión activa');
    final result = await _client.rpc('get_dashboard_cliente', params: {'p_user_id': _userId});
    return result as Map<String, dynamic>;
  }

  Future<Map<String, dynamic>> getPerfil() async {
    if (_userId == null) throw ApiException('No hay sesión activa');
    final perfil = await _client
        .from('perfiles_clientes')
        .select('nombres, apellidos, dni, email, tipo_negocio, antiguedad_negocio, zona_negocio, estado_cliente')
        .eq('user_id', _userId!)
        .maybeSingle();
    if (perfil == null) throw ApiException('Perfil no encontrado');
    return Map<String, dynamic>.from(perfil);
  }

  Future<List<Map<String, dynamic>>> getSolicitudes(String dniCliente) async {
    if (_userId == null) throw ApiException('No hay sesión activa');
    final solicitudes = await _client
        .from('solicitudes_credito')
        .select('id, created_at, monto_solicitado, plazo_meses, estado, nombres, apellidos, numero_expediente')
        .eq('documento', dniCliente)
        .order('created_at', ascending: false);
    return solicitudes.map((s) => Map<String, dynamic>.from(s)).toList();
  }

  Future<void> logout() async {
    await _client.auth.signOut();
  }
}
