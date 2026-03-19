import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/presentation/cubit/auth_state.dart';
import '../di/setup_di.dart';
import '../logging/interfaces/i_logger_service.dart';

/// Guardia de Rutas de Autenticación.
///
/// SOLID (SRP): Delega al 100% la responsabilidad de decidir qué usuario
/// puede ver qué rutas basada en el contexto de negocio (Autenticación).
///
/// SOLID (OCP): Utiliza listas configurables de rutas públicas.
/// Si hay nuevas rutas públicas (Ej: Políticas), solo agregas a la lista,
/// sin modificar jamás los "if" estructurales.
class AuthGuard {
  // Lista declarativa de rutas abiertas a todo público sin sesión
  static const List<String> publicRoutes = ['/login', '/forgot-password'];

  static const String splashRoute = '/splash';
  static const String homeRoute = '/home';
  static const String loginRoute = '/login';

  /// Evalúa la navegación en base al estado de autenticación actual
  static String? evaluate(
    BuildContext context,
    GoRouterState state,
    AuthState authState,
  ) {
    // 1. Obtenemos el Logger del DI Container (Principio DIP + Service Locator)
    final logger = locator<ILoggerService>();
    final location = state.matchedLocation;

    logger.debug(
      'AuthGuard Evaluando navegación a $location (Estado: $authState)',
    );

    final isGoingToPublicRoute = publicRoutes.contains(location);
    final isGoingToSplash = location == splashRoute;

    // 1. Si apenas abrimos la app y el Cubit está intentando despertar (Loading)
    // Nos mantenemos donde estamos (usualmente Splash)
    if (authState is AuthLoading) {
      logger.debug(
        'AuthGuard -> Acción: null (Quedarse cargando en $location)',
      );
      return null;
    }

    if (authState is AuthInitial || authState is AuthError) {
      if (!isGoingToPublicRoute) {
        logger.warning(
          'AuthGuard -> Acción: $loginRoute (Acceso restringido a ruta protegida)',
        );
        return loginRoute;
      }
    }

    // 3. Si la sesión es válida (AuthSuccess)
    if (authState is AuthSuccess) {
      // Si está logueado, no tiene por qué estar merodeando en Login o Recuprar Contraseña
      if (isGoingToPublicRoute || isGoingToSplash) {
        logger.info(
          'AuthGuard -> Acción: $homeRoute (Redirigiendo usuario logueado)',
        );
        return homeRoute;
      }
    }

    logger.debug('AuthGuard -> Acción: null (Paso permitido hacia $location)');
    return null;
  }
}
