// lib/features/auth/data/repositories/auth_repository_impl.dart
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/user.dart';
import '../../domain/failures/auth_failure.dart';
import '../../domain/repositories/i_auth_repository.dart';
import '../datasources/interfaces/i_remote_auth_datasource.dart';
import '../datasources/interfaces/i_local_auth_datasource.dart';
import '../exceptions/auth_exceptions.dart';

import '../../../../core/network/interfaces/i_network_info.dart';
import '../../../../core/logging/interfaces/i_logger_service.dart';

/// Implementación concreta del Repositorio de Domain.
///
/// SOLID (LSP): Esta clase puede sustituir a IAuthRepository en cualquier lugar.
@Injectable(as: IAuthRepository)
class AuthRepositoryImpl implements IAuthRepository {
  final IRemoteAuthDataSource remoteDataSource;
  final ILocalAuthDataSource localDataSource;
  final INetworkInfo networkInfo;
  final ILoggerService logger;

  AuthRepositoryImpl(
    this.remoteDataSource,
    this.localDataSource,
    this.networkInfo,
    this.logger,
  );

  @override
  Future<Either<AuthFailure, User>> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    // 1. Verificamos conexión a Internet antes de tocar la capa remota
    // SOLID (SRP/OCP): Se delega la infraestructura. Orquestación pura.
    final isConnected = await networkInfo.isConnected;
    if (!isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      final userModel = await remoteDataSource.loginWithEmailPassword(
        email: email,
        password: password,
      );

      // Guardar sesión tras éxito
      await localDataSource.saveUserSession(userModel);

      return Right(userModel);
    } on UnauthorizedException catch (e, stackTrace) {
      logger.warning('Credenciales inválidas para $email', error: e, stackTrace: stackTrace);
      return Left(InvalidCredentialsFailure());
    } on RestApiException catch (e, stackTrace) {
      logger.error('Error de API al hacer login', error: e, stackTrace: stackTrace);
      return Left(ServerFailure(e.message));
    } catch (e, stackTrace) {
      logger.error('Error inesperado durante login de $email', error: e, stackTrace: stackTrace);
      return Left(ServerFailure('Error inesperado de red'));
    }
  }

  @override
  Future<Either<AuthFailure, User>> loginWithGoogle() async {
    try {
      final userModel = await remoteDataSource.loginWithGoogle();
      await localDataSource.saveUserSession(userModel);
      return Right(userModel);
    } catch (e, stackTrace) {
      logger.error('Error en Google Login', error: e, stackTrace: stackTrace);
      return Left(ServerFailure('Cachado por AuthRepositoryImpl pero no implementado 100%'));
    }
  }

  @override
  Future<Either<AuthFailure, User>> checkAuthStatus() async {
    try {
      final userModel = await localDataSource.getUserSession();
      if (userModel != null) {
        return Right(userModel);
      } else {
        return Left(InvalidCredentialsFailure()); // No session found
      }
    } catch (e, stackTrace) {
      logger.warning('Error leyendo sesión local de hive_secure_storage', error: e, stackTrace: stackTrace);
      return Left(ServerFailure('Error leyendo sesión local'));
    }
  }

  @override
  Future<void> logout() async {
    await localDataSource.clearSession();
  }

  @override
  Future<Either<AuthFailure, void>> forgotPassword(String email) async {
    // 1. Verificación universal de red para cualquier llamada API
    if (!await networkInfo.isConnected) {
      return const Left(NetworkFailure());
    }

    try {
      await remoteDataSource.forgotPassword(email);
      return const Right(null);
    } catch (e, stackTrace) {
      logger.error('Error al solicitar recuperación de contraseña', error: e, stackTrace: stackTrace);
      return const Left(ServerFailure('No se pudo enviar el correo de recuperación'));
    }
  }
}
