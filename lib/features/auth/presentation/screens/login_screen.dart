// lib/features/auth/presentation/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formz/formz.dart';
import 'package:go_router/go_router.dart';
import 'package:prueba_solid/l10n/app_localizations.dart';

import '../../../../core/di/setup_di.dart';
import '../../../../core/localization/cubit/locale_cubit.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';
import '../cubit/login_cubit.dart';
import '../cubit/login_state.dart';
import '../widgets/custom_text_field.dart';

/// Screen de Login de la aplicación principal.
///
/// SOLID (SRP y OCP): Esta vista ahora es estúpida ("Dumb View").
/// No contiene State, GlobalKeys, Controllers, ni Regex. Solo lee
/// el estado inmutable del Cubit y repinta la UI reactivamente.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Proveemos el LoginCubit local, exclusivo de esta pantalla,
    // inyectado via Factory para que nazca limpio en cada ingreso.
    return BlocProvider<LoginCubit>(
      create: (context) => locator<LoginCubit>(),
      child: const _LoginScreenView(),
    );
  }
}

class _LoginScreenView extends StatelessWidget {
  const _LoginScreenView();

  @override
  Widget build(BuildContext context) {
    // 🌐 Obtenemos el traductor universal dictado por el celular del usuario
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.loginTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            tooltip: l10n.changeLanguageTooltip,
            // SOLID (SRP): La Vista vuelve a ser completamente tonta (Dumb View).
            // Le delega el trabajo pesado al Cubit.
            onPressed: () => context.read<LocaleCubit>().toggleLanguage(),
          ),
        ],
      ),
      body: MultiBlocListener(
        listeners: [
          // 1. Escuchamos al AuthCubit GLOBAL (para Login con Google o sesión general)
          BlocListener<AuthCubit, AuthState>(
            listener: (context, state) {
              if (state is AuthError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(state.message),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
              } else if (state is AuthSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(l10n.welcomeMessage(state.user.name)),
                    backgroundColor: Theme.of(context).colorScheme.primary, // Color de éxito abstracto
                  ),
                );
              }
            },
          ),

          // 2. Escuchamos al LoginCubit LOCAL (para feedback del formulario reactivo)
          BlocListener<LoginCubit, LoginState>(
            listenWhen: (previous, current) =>
                previous.status != current.status,
            listener: (context, state) {
              if (state.status.isFailure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.errorMessage ?? l10n.genericAuthError,
                    ),
                    backgroundColor: Theme.of(context).colorScheme.error,
                  ),
                );
              } else if (state.status.isSuccess) {
                // Si el Login local es exitoso, le avisamos al Cubit Global
                // que verifique la sesión en el secure storage para detonar el ruteo.
                context.read<AuthCubit>().checkSession();
              }
            },
          ),
        ],
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // CAJA DE EMAIL REACTIVA
                BlocBuilder<LoginCubit, LoginState>(
                  buildWhen: (previous, current) =>
                      previous.email != current.email,
                  builder: (context, state) {
                    return CustomTextField(
                      labelText: l10n.emailLabel,
                      keyboardType: TextInputType.emailAddress,
                      onChanged: (email) =>
                          context.read<LoginCubit>().emailChanged(email),
                      errorText: state.email.displayError != null
                          ? l10n.invalidEmailError
                          : null,
                    );
                  },
                ),
                const SizedBox(height: 16),

                // CAJA DE PASSWORD REACTIVA
                BlocBuilder<LoginCubit, LoginState>(
                  buildWhen: (previous, current) =>
                      previous.password != current.password,
                  builder: (context, state) {
                    return CustomTextField(
                      labelText: l10n.passwordLabel,
                      obscureText: true,
                      onChanged: (password) =>
                          context.read<LoginCubit>().passwordChanged(password),
                      errorText: state.password.displayError != null
                          ? l10n.invalidPasswordError
                          : null,
                    );
                  },
                ),
                const SizedBox(height: 8),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      context.push('/forgot-password');
                    },
                    child: Text(l10n.forgotPassword),
                  ),
                ),
                const SizedBox(height: 24),

                // ZONA DE BOTONES REACTIVOS
                BlocBuilder<LoginCubit, LoginState>(
                  builder: (context, state) {
                    return state.status.isInProgress
                        ? const CircularProgressIndicator()
                        : Column(
                            children: [
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  // SOLID: La vista no calcula validez. Solo confía en state.isValid.
                                  // Si devolvemos 'null', Flutter instintivamente deshabilita el botón (gris).
                                  onPressed: state.isValid
                                      ? () {
                                          FocusScope.of(context).unfocus();
                                          context.read<LoginCubit>().submit();
                                        }
                                      : null,
                                  child: Text(l10n.loginButton),
                                ),
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton.icon(
                                  icon: const Icon(Icons.g_mobiledata),
                                  onPressed: () => context
                                      .read<AuthCubit>()
                                      .loginWithGoogle(),
                                  label: Text(l10n.loginGoogleButton),
                                ),
                              ),
                            ],
                          );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
