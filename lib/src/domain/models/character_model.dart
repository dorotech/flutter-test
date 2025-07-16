import '../enums/gender_enum.dart';
import '../enums/status_enum.dart';

class CharacterModel {
  final int id;
  final String name;
  final String species;
  final StatusEnum status;
  final String image;
  final String origin;
  final String type;
  final GenderEnum gender;

  CharacterModel({
    required this.id,
    required this.name,
    required this.species,
    required this.status,
    required this.image,
    required this.origin,
    required this.type,
    required this.gender,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'],
      name: json['name'] ?? 'Unknown',
      species: json['species'] ?? 'Unknown',
      status: StatusEnum.fromString(json['status']),
      image: json['image'],
      origin: json['origin']['name'] ?? 'Unknown',
      type: json['type'] ?? 'Unknown',
      gender: GenderEnum.fromString(json['gender']),
    );
  }
}
