import '../enums/status_enum.dart';

class CharacterModel {
  final int id;
  final String name;
  final StatusEnum status;
  final String image;

  CharacterModel({
    required this.id,
    required this.name,
    required this.status,
    required this.image,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'],
      name: json['name'],
      status: StatusEnum.fromString( json['status']),
      image: json['image'],
    );
  }
}
