// lib/core/network/auth_api_service.dart
import 'dart:io';
import 'dart:developer' as dev;

import '../../constants/environment/environment.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

class AuthApiService {
  final Dio _dio;

  AuthApiService()
    : _dio = Dio(
        BaseOptions(
          baseUrl: Environment.urlAuth,
          connectTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
          headers: {'Content-Type': 'application/json'},
        ),
      ) {
    // Permitir certificados auto-firmados en localhost
    (_dio.httpClientAdapter as IOHttpClientAdapter).createHttpClient = () {
      final client = HttpClient();
      client.badCertificateCallback = (cert, host, port) {
        final isLocal =
            host.contains('192.168.') ||
            host.contains('172.') ||
            host.contains('10.') ||
            host.contains('localhost') ||
            host.contains('127.0.0.1');
        return isLocal;
      };
      return client;
    };

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          dev.log('AuthApi - Antes de la peticion');
          dev.log('AuthApi - Path: base ${options.baseUrl}');
          dev.log('AuthApi - Path: ${options.path}');

          // Nota: La inyección de los tokens se hace habitualmente en
          // AuthRemoteDatasource dependiendo del endpoint (ej. login vs refresh)

          return handler.next(options);
        },
        onResponse: (response, handler) {
          dev.log('AuthApi - Response status code: ${response.statusCode}');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          dev.log('AuthApi - Error status code: ${e.response?.statusCode}');
          dev.log('AuthApi - Error message: ${e.response?.data?['message']}');
          return handler.reject(e);
        },
      ),
    );
  }

  Dio get dio => _dio;
}
