class EpisodeModel {
  final int id;
  final String name;
  final String episode;

  EpisodeModel({
    required this.id,
    required this.name,
    required this.episode,
  });

  factory EpisodeModel.fromJson(Map<String, dynamic> json) {
    return EpisodeModel(
      id: json['id'] as int,
      name: json['name'] as String? ?? '',
      episode: json['episode'] as String? ?? '',
    );
  }
}