import 'package:dio/dio.dart';
import 'package:doro_tech/src/data/service/episodes/episodes_service_impl.dart';
import 'package:doro_tech/src/domain/models/episode_model.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late EpisodesServiceImpl service;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    service = EpisodesServiceImpl(mockDio);
  });

  group('getEpisodesByIds', () {
    final episodesIds = [1, 2];
    final episodeJson1 = {
      "id": 1,
      "name": "Pilot",
      "air_date": "December 2, 2013",
      "episode": "S01E01",
      "characters": [],
      "url": "",
      "created": ""
    };
    final episodeJson2 = {
      "id": 2,
      "name": "Lawnmower Dog",
      "air_date": "December 9, 2013",
      "episode": "S01E02",
      "characters": [],
      "url": "",
      "created": ""
    };
    final episodeModel1 = EpisodeModel.fromJson(episodeJson1);
    final episodeModel2 = EpisodeModel.fromJson(episodeJson2);
    final successResponseData = [episodeJson1, episodeJson2];

    test('should return a list of EpisodeModel on success', () async {
      when(() => mockDio.get(
            'https://rickandmortyapi.com/api/episode/$episodesIds',
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: successResponseData,
            statusCode: 200,
          ));

      final result = await service.getEpisodesByIds(
        episodesIds: episodesIds,
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), isA<List<EpisodeModel>>());
      expect(result.getOrNull()!.length, 2);
      expect(result.getOrNull()![0].id, episodeModel1.id);
      expect(result.getOrNull()![1].id, episodeModel2.id);
      verify(() => mockDio.get(
            'https://rickandmortyapi.com/api/episode/[1, 2]',
          )).called(1);
    });

    test('should return an AppError on server error (non-200 status)', () async {
      when(() => mockDio.get(
            'https://rickandmortyapi.com/api/episode/$episodesIds',
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 500,
            statusMessage: 'Internal Server Error',
          ));

      final result = await service.getEpisodesByIds(
        episodesIds: episodesIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.server);
    });

    test('should return an AppError on DioException (network error)', () async {
      when(() => mockDio.get(
            'https://rickandmortyapi.com/api/episode/$episodesIds',
          )).thenThrow(DioException(
            requestOptions: RequestOptions(path: ''),
            type: DioExceptionType.connectionError,
            error: 'Network Error',
          ));

      final result = await service.getEpisodesByIds(
        episodesIds: episodesIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.network);
    });

    test('should return an AppError on unexpected error', () async {
      when(() => mockDio.get(
            'https://rickandmortyapi.com/api/episode/$episodesIds',
          )).thenThrow(Exception('Unexpected error'));

      final result = await service.getEpisodesByIds(
        episodesIds: episodesIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.local);
    });
  });
}
