import 'package:jolly_podcast_app/features/podcasts/data/podcast_api.dart';
import 'package:jolly_podcast_app/features/podcasts/models/podcast_model.dart';

class PodcastRepository {
  final PodcastApi api;

  PodcastRepository(this.api);

  Future<List<Episode>> getLatestPodcasts() async {
    final raw = await api.fetchLatestPodcasts();
    return raw.map((e) => Episode.fromJson(e)).toList();
  }
}
