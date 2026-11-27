class AnimeEpisode {
  final String title;
  final String link;

  AnimeEpisode({required this.title, required this.link});

  factory AnimeEpisode.fromJson(Map<String, dynamic> json) {
    return AnimeEpisode(
      title: json['title'] ?? 'Sin título',
      link: json['link'] ?? '',
    );
  }
}
