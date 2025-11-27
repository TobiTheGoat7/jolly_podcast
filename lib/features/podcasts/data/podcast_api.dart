import 'package:dio/dio.dart';

class PodcastApi {
  final Dio dio;
  PodcastApi(this.dio);

  Future<List<dynamic>> fetchLatestPodcasts() async {
    final r = await dio.get('/api/episodes/latest');

    return r.data["data"]["data"]["data"];
  }
}
