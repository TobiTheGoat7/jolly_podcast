class EpisodeResponse {
  final List<Episode> episodes;

  EpisodeResponse({required this.episodes});

  factory EpisodeResponse.fromJson(Map<String, dynamic> json) {
    final list = json["data"]["data"]["data"] as List;
    return EpisodeResponse(
      episodes: list.map((e) => Episode.fromJson(e)).toList(),
    );
  }
}

class Episode {
  final int id;
  final int podcastId;
  final String title;
  final String description;
  final String pictureUrl;
  final String contentUrl;
  final int duration;
  final Podcast podcast;

  Episode({
    required this.id,
    required this.podcastId,
    required this.title,
    required this.description,
    required this.pictureUrl,
    required this.contentUrl,
    required this.duration,
    required this.podcast,
  });

  factory Episode.fromJson(Map<String, dynamic> json) {
    return Episode(
      id: json["id"],
      podcastId: json["podcast_id"],
      title: json["title"],
      description: json["description"] ?? "",
      pictureUrl: json["picture_url"],
      contentUrl: json["content_url"],
      duration: json["duration"] ?? 0,
      podcast: Podcast.fromJson(json["podcast"]),
    );
  }
}

class Podcast {
  final int id;
  final String title;
  final String author;
  final String pictureUrl;
  final String category;

  Podcast({
    required this.id,
    required this.title,
    required this.author,
    required this.pictureUrl,
    required this.category,
  });

  factory Podcast.fromJson(Map<String, dynamic> json) {
    return Podcast(
      id: json["id"],
      title: json["title"],
      author: json["author"],
      pictureUrl: json["picture_url"],
      category: json["category_name"] ?? "",
    );
  }
}
