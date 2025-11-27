import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:jolly_podcast_app/features/podcasts/models/podcast_model.dart';
import 'package:jolly_podcast_app/features/podcasts/presentation/podcast_player_screen.dart';
import 'package:jolly_podcast_app/features/podcasts/providers/providers.dart';


class PodcastListScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final size = MediaQuery.of(context).size;
    final asyncPodcasts = ref.watch(podcastListProvider);
    final width = MediaQuery.of(context).size.width;

    // Screen responsive layout
    int crossAxisCount =
        width > 900
            ? 5
            : width > 700
            ? 4
            : width > 500
            ? 3
            : 2;

    return Scaffold(
      backgroundColor: const Color(0xFF001010),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 10),

            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Text(
                    "Top Jolly",
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: size.width * 0.0465,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const Spacer(),
                  Icon(Icons.person, color: Colors.white),
                  const SizedBox(width: 10),
                  Icon(Icons.search, color: Colors.white),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Sort
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Icon(Icons.sort, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text(
                    "Sort by: Ascending",
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: size.width * 0.0465,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // Body
            Expanded(
              child: asyncPodcasts.when(
                loading:
                    () => const Center(
                      child: CircularProgressIndicator(color: Colors.green),
                    ),
                error:
                    (err, _) => Center(
                      child: Text(
                        err.toString(),
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                data:
                    (episode) => GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        mainAxisSpacing: 14,
                        crossAxisSpacing: 14,
                        childAspectRatio: 0.68,
                      ),
                      itemCount: 6,
                      itemBuilder: (context, i) {
                        final e = episode[i];
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => PodcastPlayerScreen(episode: e),
                              ),
                            );
                          },
                          child: PodcastCard(
                            podcast: e.podcast,
                            title: e.title,
                            pictureUrl: e.pictureUrl,
                          ),
                        );
                      },
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PodcastCard extends StatelessWidget {
  final Podcast podcast;
  final String title;
  final String pictureUrl;

  const PodcastCard({
    required this.podcast,
    required this.title,
    required this.pictureUrl,
  });

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF232020),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              pictureUrl,
              height: size.height * 0.183,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(height: 7),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.nunito(
                color: Colors.white,
                fontSize: size.width * 0.0372,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              "By ${podcast.author}",
              style: GoogleFonts.nunito(
                color: Color(0xffA7A7A7),
                fontSize: size.width * 0.0302,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
