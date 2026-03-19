// lib/features/auth/data/datasources/secure_local_auth_datasource_impl.dart
import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../models/user_model.dart';
import '../interfaces/i_local_auth_datasource.dart';

/// Implementación del almacenamiento local seguro.
/// Utiliza Keychain en iOS y EncryptedSharedPreferences en Android.
class SecureLocalAuthDataSourceImpl implements ILocalAuthDataSource {
  final FlutterSecureStorage secureStorage;

  static const _userKey = 'cached_user_session';
  static const _tokenKey = 'auth_jwt_token';
  static const _refreshTokenKey = 'auth_refresh_token';

  SecureLocalAuthDataSourceImpl(this.secureStorage);

  @override
  Future<void> saveUserSession(UserModel user) async {
    final jsonString = jsonEncode(user.toJson());
    await secureStorage.write(key: _userKey, value: jsonString);
    if (user.token != null) {
      await saveTokens(
        token: user.token!,
        refreshToken: user.refreshToken ?? '',
      );
    }
  }

  @override
  Future<UserModel?> getUserSession() async {
    final jsonString = await secureStorage.read(key: _userKey);
    if (jsonString != null && jsonString.isNotEmpty) {
      try {
        final Map<String, dynamic> map = jsonDecode(jsonString);
        return UserModel.fromJson(map);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  @override
  Future<void> saveTokens({
    required String token,
    required String refreshToken,
  }) async {
    await secureStorage.write(key: _tokenKey, value: token);
    await secureStorage.write(key: _refreshTokenKey, value: refreshToken);
  }

  @override
  Future<String?> getToken() async {
    return await secureStorage.read(key: _tokenKey);
  }

  @override
  Future<String?> getRefreshToken() async {
    return await secureStorage.read(key: _refreshTokenKey);
  }

  @override
  Future<void> clearSession() async {
    await secureStorage.deleteAll(); // Limpia todas las credenciales
  }
}
