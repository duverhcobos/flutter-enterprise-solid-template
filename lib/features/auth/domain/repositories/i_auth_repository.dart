// lib/features/auth/domain/repositories/i_auth_repository.dart
import 'package:dartz/dartz.dart';
import '../entities/user.dart';
import '../failures/auth_failure.dart';

/// Contrato del Repositorio de Autenticación.
///
/// SOLID (DIP): Los casos de uso (capa superior) dependerán de esta interfaz
/// y NO de la implementación concreta de la base de datos o API.
abstract class IAuthRepository {
  Future<Either<AuthFailure, User>> loginWithEmailPassword({
    required String email,
    required String password,
  });

  Future<Either<AuthFailure, User>> loginWithGoogle();

  /// Solicita un restablecimiento de contraseña
  Future<Either<AuthFailure, void>> forgotPassword(String email);

  /// Verifica si hay una sesión activa guardada localmente
  Future<Either<AuthFailure, User>> checkAuthStatus();

  /// Limpia la sesión actual
  Future<void> logout();
}
