// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get loginTitle => 'Iniciar Sesión';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get loginButton => 'Iniciar Sesión';

  @override
  String get loginGoogleButton => 'Iniciar sesión con Google';

  @override
  String get invalidEmailError => 'Ingresa un correo con formato válido';

  @override
  String get invalidPasswordError => 'Mínimo 6 caracteres requeridos';

  @override
  String get genericAuthError => 'Error de autenticación';

  @override
  String get changeLanguageTooltip => 'Cambiar idioma';

  @override
  String welcomeMessage(String name) {
    return '¡Bienvenido $name!';
  }
}
