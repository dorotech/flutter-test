class CharacterModel {
  final int id;
  final String name;
  final String status;
  final String imagePath;
  final String species;
  final CharacterLocation origin;
  final CharacterLocation location;
  final String gender;
  final String type;
  final List<String> episodes;

  CharacterModel(
    this.name,
    this.status,
    this.id,
    this.imagePath,
    this.species,
    this.location,
    this.origin,
    this.episodes,
    this.gender,
    this.type,
  );

  CharacterModel.fromJson(Map<String, dynamic> json)
    : id = json['id'],
      name = json['name'],
      status = json['status'],
      imagePath = json['image'],
      species = json['species'],
      location = CharacterLocation.fromJson(json['location']),
      origin = CharacterLocation.fromJson(json['origin']),
      gender = json['gender'],
      type = json['type'],
      episodes = List<String>.from(json['episode']);
}

class CharacterResponse {
  final CharacterInfo info;
  final List<CharacterModel> results;

  CharacterResponse({required this.info, required this.results});

  CharacterResponse.fromJson(Map<String, dynamic> json)
    : info = CharacterInfo.fromJson(json['info']),
      results = List.from(json['results']).map((e) => CharacterModel.fromJson(e)).toList();
}

class CharacterInfo {
  final int count;
  final int pages;
  final String? next;
  final String? prev;

  CharacterInfo({required this.count, required this.pages, this.next, this.prev});

  CharacterInfo.fromJson(Map<String, dynamic> json)
    : count = json['count'],
      pages = json['pages'],
      next = json['next'],
      prev = json['prev'];
}

class CharacterLocation {
  final String name;
  final String url;

  CharacterLocation({required this.name, required this.url});

  CharacterLocation.fromJson(Map<String, dynamic> json) : name = json['name'], url = json['url'];
}
