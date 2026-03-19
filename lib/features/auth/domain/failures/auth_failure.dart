// lib/features/auth/domain/failures/auth_failure.dart
import 'package:equatable/equatable.dart';

/// Base class para manejar fallos en la capa de Domain.
/// 
/// SOLID (OCP - Open/Closed Principle): 
/// AuthFailure está abierta a la extensión (podemos crear nuevas clases 
/// como NetworkFailure, CredentialsFailure) pero cerrada a la modificación.
abstract class AuthFailure extends Equatable {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class InvalidCredentialsFailure extends AuthFailure {
  const InvalidCredentialsFailure() : super('Correo o contraseña incorrectos.');
}

class NetworkFailure extends AuthFailure {
  const NetworkFailure() : super('No se pudo conectar al servidor.');
}

/// Ocurre cuando hay un error en el servidor o de red.
class ServerFailure extends AuthFailure {
  const ServerFailure([String? message]) : super(message ?? 'Ocurrió un error en el servidor. Inténtalo más tarde.');
}

class UnknownAuthFailure extends AuthFailure {
  const UnknownAuthFailure(super.message);
}
