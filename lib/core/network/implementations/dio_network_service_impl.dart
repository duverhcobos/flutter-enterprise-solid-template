import 'package:dio/dio.dart';
import 'package:prueba_solid/features/auth/data/exceptions/auth_exceptions.dart';
import '../interfaces/i_network_service.dart';

/// Implementación del cliente de Red usando Dio.
class DioNetworkServiceImpl implements INetworkService {
  final Dio dio;

  DioNetworkServiceImpl(this.dio);

  @override
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters}) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters);
      return response.data;
    } on DioException catch (e) {
      _handleDioError(e);
    }
  }

  @override
  Future<dynamic> post(String path, {Map<String, dynamic>? data}) async {
    try {
      final response = await dio.post(path, data: data);
      // Dio ya parsea el JSON a Map<String, dynamic> en response.data
      return response.data;
    } on DioException catch (e) {
      _handleDioError(e);
    } catch (e) {
      throw ServerException();
    }
  }

  void _handleDioError(DioException e) {
    if (e.response != null) {
      final statusCode = e.response!.statusCode ?? 500;
      if (statusCode == 401 || statusCode == 400) {
        throw UnauthorizedException();
      }
      throw RestApiException(
        statusCode: statusCode, 
        message: e.response!.statusMessage ?? 'Error desconocido',
      );
    } else {
      // Error de red (sin internet, timeout)
      throw ServerException();
    }
  }
}
