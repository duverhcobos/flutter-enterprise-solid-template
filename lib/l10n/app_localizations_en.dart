// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get loginTitle => 'Sign In';

  @override
  String get emailLabel => 'Email';

  @override
  String get passwordLabel => 'Password';

  @override
  String get forgotPassword => 'Forgot your password?';

  @override
  String get loginButton => 'Sign In';

  @override
  String get loginGoogleButton => 'Sign in with Google';

  @override
  String get invalidEmailError => 'Please enter a valid email';

  @override
  String get invalidPasswordError => 'Minimum 6 characters required';

  @override
  String get genericAuthError => 'Authentication error';

  @override
  String get changeLanguageTooltip => 'Change language';

  @override
  String welcomeMessage(String name) {
    return 'Welcome $name!';
  }
}
