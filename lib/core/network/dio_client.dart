import 'package:dio/dio.dart';
import '../storage/token_storage.dart';

class DioClient {
  static Dio build() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://api.jollypodcast.net",
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await TokenStorage.getToken();
          if (token != null) {
            options.headers["Authorization"] = "Bearer $token";
          }
          return handler.next(options);
        },
      ),
    );
    return dio;
  }
}
