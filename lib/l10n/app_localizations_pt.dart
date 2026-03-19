// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get loginTitle => 'Entrar';

  @override
  String get emailLabel => 'E-mail';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get forgotPassword => 'Esqueceu sua senha?';

  @override
  String get loginButton => 'Entrar';

  @override
  String get loginGoogleButton => 'Entrar com o Google';

  @override
  String get invalidEmailError => 'Insira um e-mail com formato válido';

  @override
  String get invalidPasswordError => 'Mínimo de 6 caracteres obrigatório';

  @override
  String get genericAuthError => 'Erro de autenticação';

  @override
  String get changeLanguageTooltip => 'Mudar idioma';

  @override
  String welcomeMessage(String name) {
    return 'Bem-vindo $name!';
  }
}
