import 'package:doro_tech/src/domain/models/episode_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('EpisodeModel', () {
    test('fromJson should correctly parse JSON', () {
      final json = {
        "id": 1,
        "name": "Pilot",
        "air_date": "December 2, 2013",
        "episode": "S01E01",
        "characters": [
          "https://rickandmortyapi.com/api/character/1",
          "https://rickandandmortyapi.com/api/character/2"
        ],
        "url": "https://rickandmortyapi.com/api/episode/1",
        "created": "2017-11-10T12:42:04.162Z"
      };

      final episode = EpisodeModel.fromJson(json);

      expect(episode.id, 1);
      expect(episode.name, "Pilot");
      expect(episode.episode, "S01E01");
    });

    test('fromJson should handle missing values gracefully', () {
      final json = {
        "id": 2,
        "name": null,
        "episode": null,
      };

      final episode = EpisodeModel.fromJson(json);

      expect(episode.id, 2);
      expect(episode.name, '');
      expect(episode.episode, '');
    });
  });
}