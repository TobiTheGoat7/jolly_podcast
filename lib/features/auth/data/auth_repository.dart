import 'package:jolly_podcast_app/features/auth/data/auth_api.dart';

class AuthRepository {
  final AuthApi api;

  AuthRepository(this.api);

  Future<String> login(String phone, String password) async {
    final response = await api.login(phone, password);
    final token = response.data["data"]["token"];
    return token;
  }
}
