import 'package:dio/dio.dart';

class AuthApi {
  final Dio dio;
  AuthApi(this.dio);

  Future<Response> login(String phone, String password) {
    final formData = FormData.fromMap({
      "phone_number": phone,
      "password": password,
    });

    return dio.post(
      '/api/auth/login',
      data: formData,
      options: Options(contentType: 'multipart/form-data'),
    );
  }
}
