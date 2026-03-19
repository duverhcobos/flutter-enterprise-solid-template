import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:prueba_solid/features/auth/data/exceptions/auth_exceptions.dart';
import '../interfaces/i_network_service.dart';

/// Implementación del cliente de Red usando Http.
class HttpNetworkServiceImpl implements INetworkService {
  final http.Client client;
  final String baseUrl = 'https://dummyjson.com'; // Base URL para HTTP

  HttpNetworkServiceImpl(this.client);

  @override
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final uri = Uri.parse(
        '$baseUrl$path',
      ).replace(queryParameters: queryParameters);
      final response = await client.get(uri);
      return _processResponse(response);
    } catch (e) {
      if (e is RestApiException) rethrow;
      throw ServerException();
    }
  }

  @override
  Future<dynamic> post(String path, {Map<String, dynamic>? data}) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await client.post(
        uri,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );
      return _processResponse(response);
    } catch (e) {
      if (e is RestApiException) rethrow;
      throw ServerException();
    }
  }

  dynamic _processResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body);
    } else if (response.statusCode == 401 || response.statusCode == 400) {
      throw UnauthorizedException();
    } else {
      throw RestApiException(
        statusCode: response.statusCode,
        message: 'Http Error',
      );
    }
  }
}
