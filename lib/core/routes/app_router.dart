import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/cubit/auth_cubit.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import 'go_router_refresh_stream.dart';
import 'custom_transitions.dart';
import 'auth_guard.dart';

/// Configuración central del enrutador de la aplicación.
///
/// SOLID (SRP): Esta clase es tonta ("Dumb Config").
/// Solo define "qué URL pinta qué pantalla" y las transiciones animadas.
/// La compleja lógica de seguridad ha sido cedida permanentemente a `AuthGuard`.
class AppRouter {
  final AuthCubit authCubit;

  AppRouter(this.authCubit);

  late final GoRouter router = GoRouter(
    initialLocation: '/splash',
    // Le explicamos a GoRouter que re-evalúe el redirect CADA VEZ que el cubit emita
    refreshListenable: GoRouterRefreshStream(authCubit.stream),
    // Delegación limpia de responsabilidad (SRP)
    redirect: (context, state) =>
        AuthGuard.evaluate(context, state, authCubit.state),
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => CustomTransitions.fade(
          context: context,
          state: state,
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => CustomTransitions.slideUp(
          context: context,
          state: state,
          child: const LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/forgot-password',
        pageBuilder: (context, state) => CustomTransitions.fade(
          context: context,
          state: state,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => CustomTransitions.fade(
          context: context,
          state: state,
          duration: const Duration(milliseconds: 700),
          child: const HomeScreen(),
        ),
      ),
    ],
  );
}
