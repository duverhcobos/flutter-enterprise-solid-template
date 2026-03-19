// lib/features/auth/data/datasources/remote_auth_datasource_impl.dart
import 'package:injectable/injectable.dart';
import '../../../../../core/network/interfaces/i_network_service.dart';
import '../../models/user_model.dart';
import '../interfaces/i_remote_auth_datasource.dart';

/// Implementación ÚNICA del DataSource remoto.
///
/// SOLID (DIP): Ahora esta clase no depende ni de Dio ni de Http.
/// Depende del `INetworkService` central de la app. Si cambias
/// el proveedor de red, esta clase NUNCA cambiará.
@Injectable(as: IRemoteAuthDataSource)
class RemoteAuthDataSourceImpl implements IRemoteAuthDataSource {
  final INetworkService networkService;

  RemoteAuthDataSourceImpl(this.networkService);

  @override
  Future<UserModel> loginWithEmailPassword({
    required String email,
    required String password,
  }) async {
    // TRUCO PARA API DE PRUEBAS: DummyJSON exige nombres de usuarios puros (ej. 'emilys').
    // Como nuestro Dominio ahora es ESTRICTO y exige un correo real con '@', 
    // tomaremos todo lo que escriba el usuario ANTES del arroba y se lo enviaremos a la API.
    final fakeUsername = email.contains('@') ? email.split('@')[0] : email;

    final responseData = await networkService.post(
      '/auth/login',
      data: {
        'username': fakeUsername,
        'password': password,
      },
    );

    // Mapeamos el JSON dinámico devuelto al Modelo y fin.
    return UserModel.fromJson(responseData);
  }

  @override
  Future<UserModel> loginWithGoogle() async {
    await Future.delayed(const Duration(seconds: 1));
    return const UserModel(
      id: '2',
      email: 'user@google.com',
      name: 'Google User',
    );
  }

  @override
  Future<void> forgotPassword(String email) async {
    // Simulamos la latencia de la red (Mock) ya que DummyJSON no tiene este endpoint
    await Future.delayed(const Duration(seconds: 1));
    return;
  }
}
