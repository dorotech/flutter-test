import 'package:doro_tech/src/domain/enums/gender_enum.dart';
import 'package:doro_tech/src/domain/enums/status_enum.dart';
import 'package:doro_tech/src/domain/models/character_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CharacterModel', () {
    test('fromJson should correctly parse JSON', () {
      final json = {
        "id": 1,
        "name": "Rick Sanchez",
        "status": "Alive",
        "species": "Human",
        "type": "",
        "gender": "Male",
        "origin": {"name": "Earth (C-137)", "url": "https://rickandmortyapi.com/api/location/1"},
        "location": {"name": "Citadel of Ricks", "url": "https://rickandmortyapi.com/api/location/3"},
        "image": "https://rickandmortyapi.com/api/character/avatar/1.jpeg",
        "episode": [
          "https://rickandmortyapi.com/api/episode/1",
          "https://rickandmortyapi.com/api/episode/2"
        ],
        "url": "https://rickandmortyapi.com/api/character/1",
        "created": "2017-11-04T18:48:46.250Z"
      };

      final character = CharacterModel.fromJson(json);

      expect(character.id, 1);
      expect(character.name, "Rick Sanchez");
      expect(character.status, StatusEnum.alive);
      expect(character.species, "Human");
      expect(character.gender, GenderEnum.male);
      expect(character.origin, "Earth (C-137)");
      expect(character.location, "Citadel of Ricks");
      expect(character.image, "https://rickandmortyapi.com/api/character/avatar/1.jpeg");
      expect(character.episodesIds, [1, 2]);
    });

    test('fromJson should handle null or missing values gracefully', () {
      final json = {
        "id": 2,
        "name": null,
        "status": null,
        "species": null,
        "type": null,
        "gender": null,
        "origin": {"name": null, "url": null},
        "location": {"name": null, "url": null},
        "image": null,
        "episode": [],
        "url": null,
        "created": null
      };

      final character = CharacterModel.fromJson(json);

      expect(character.id, 2);
      expect(character.name, "Unknown");
      expect(character.status, StatusEnum.unknown);
      expect(character.species, "Unknown");
      expect(character.gender, GenderEnum.unknown);
      expect(character.origin, "Unknown");
      expect(character.location, "Unknown");
      expect(character.image, '');
      expect(character.episodesIds, isEmpty);
    });
  });
}