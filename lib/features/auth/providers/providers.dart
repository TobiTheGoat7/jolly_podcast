import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:jolly_podcast_app/core/network/dio_client.dart';
import 'package:jolly_podcast_app/core/storage/token_storage.dart';
import 'package:jolly_podcast_app/features/auth/data/auth_api.dart';
import 'package:jolly_podcast_app/features/auth/data/auth_repository.dart';




final dioProvider = Provider((ref) => DioClient.build());

final authApiProvider = Provider((ref) => AuthApi(ref.read(dioProvider)));

final authRepoProvider = Provider(
  (ref) => AuthRepository(ref.read(authApiProvider)),
);

final loginProvider = StateNotifierProvider<LoginController, AsyncValue<void>>(
  (ref) => LoginController(ref.read(authRepoProvider)),
);

class LoginController extends StateNotifier<AsyncValue<void>> {
  final AuthRepository repo;
  LoginController(this.repo) : super(const AsyncValue.data(null));

  Future<void> login(String phone, String password) async {
    state = const AsyncValue.loading();
    try {
      final token = await repo.login(phone, password);
      await TokenStorage.saveToken(token);
      state = const AsyncValue.data(null);
    } catch (e) {
      state = AsyncValue.error("Invalid credentials", StackTrace.current);
    }
  }
}
