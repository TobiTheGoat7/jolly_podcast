import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:jolly_podcast_app/features/auth/providers/providers.dart';
import 'package:jolly_podcast_app/features/podcasts/data/podcast_api.dart';
import 'package:jolly_podcast_app/features/podcasts/data/podcast_repository.dart';
import 'package:jolly_podcast_app/features/podcasts/models/podcast_model.dart';

final podcastApiProvider = Provider((ref) => PodcastApi(ref.read(dioProvider)));

final podcastRepoProvider = Provider(
    (ref) => PodcastRepository(ref.read(podcastApiProvider)));

final podcastListProvider =
    FutureProvider<List<Episode>>((ref) async {
  return ref.read(podcastRepoProvider).getLatestPodcasts();
});
