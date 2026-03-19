// lib/features/auth/data/datasources/i_remote_auth_datasource.dart
import '../../models/user_model.dart';

/// Contrato para la fuente de datos remota.
///
/// SOLID (ISP - Interface Segregation Principle):
/// Solo contiene métodos relevantes para auth remoto. Si más adelante
/// introducimos un LocalAuthDataSource, tendrá su propia interfaz en lugar de
/// forzar métodos en una interfaz masiva.
abstract class IRemoteAuthDataSource {
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<UserModel> loginWithGoogle();

  /// Envía la solicitud de recuperación de contraseña al servidor
  Future<void> forgotPassword(String email);
}
