// lib/core/network/interceptors/refresh_token_interceptor.dart
import 'package:dio/dio.dart';

/// Interceptor responsable de capturar errores 401 y refrescar el token.
///
/// Arquitectura: Cuando el token expira, captura la respuesta fallida,
/// frena la cascada de errores, manda a refrescar silenciosamente usando
/// el Repositorio de Auth, y re-intenta la petición original.
class RefreshTokenInterceptor extends Interceptor {
  
  // Por simplicidad de inyección cíclica, puedes usar un callback
  // o inyectar directamente el caso de uso de refresh.
  
  RefreshTokenInterceptor();

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // Si la API nos expulsa porque el token expiró
    if (err.response?.statusCode == 401) {
      // 1. Llamar al RefreshTokenUseCase o Repository
      // 2. Guardar el nuevo token con ILocalAuthDataSource
      // 3. Clonar la Request original con el nuevo token inyectado
      // 4. Retornar handler.resolve(nuevaRespuesta);

      /* Ejemplo de lógica:
      final isRefreshed = await refreshUseCase();
      if(isRefreshed) {
        final options = err.requestOptions;
        options.headers['Authorization'] = 'Bearer $nuevoToken';
        final cloneReq = await dio.fetch(options);
        return handler.resolve(cloneReq);
      }
      */
    }
    
    // Si no es un 401 o falló el refresh, pasamos el error como siempre
    super.onError(err, handler);
  }
}
