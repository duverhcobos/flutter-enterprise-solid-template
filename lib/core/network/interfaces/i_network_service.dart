// lib/core/network/i_network_service.dart

/// Contrato para el cliente Http de la aplicación.
/// 
/// Al crear esta interfaz, los DataSources (como AuthDataSource) ya no
/// dependerán de "Dio" ni de "Http", sino de este contrato dinámico.
abstract class INetworkService {
  Future<dynamic> post(String path, {Map<String, dynamic>? data});
  Future<dynamic> get(String path, {Map<String, dynamic>? queryParameters});
}
