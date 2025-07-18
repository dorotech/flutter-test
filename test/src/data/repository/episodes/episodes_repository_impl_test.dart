import 'package:doro_tech/src/data/repository/episodes/episodes_repository_impl.dart';
import 'package:doro_tech/src/data/service/episodes/episodes_service.dart';
import 'package:doro_tech/src/domain/models/episode_model.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockEpisodesService extends Mock implements IEpisodesService {}

void main() {
  late EpisodesRepositoryImpl repository;
  late MockEpisodesService mockEpisodesService;

  setUp(() {
    mockEpisodesService = MockEpisodesService();
    repository = EpisodesRepositoryImpl(episodesService: mockEpisodesService);
  });

  group('getEpisodesByIds', () {
    final episodesIds = [1, 2, 3];
    final episodeModel = EpisodeModel(
      id: 1,
      name: 'Pilot',
      episode: 'S01E01',
    );
    final List<EpisodeModel> episodeList = [episodeModel];

    test('should return a list of EpisodeModel on success', () async {
      when(() => mockEpisodesService.getEpisodesByIds(
            episodesIds: episodesIds,
          )).thenAnswer((_) async => Success(episodeList));

      final result = await repository.getEpisodesByIds(
        episodesIds: episodesIds,
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), episodeList);
      verify(() => mockEpisodesService.getEpisodesByIds(
            episodesIds: episodesIds,
          )).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockEpisodesService.getEpisodesByIds(
            episodesIds: episodesIds,
          )).thenAnswer((_) async => Failure(appError));

      final result = await repository.getEpisodesByIds(
        episodesIds: episodesIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockEpisodesService.getEpisodesByIds(
            episodesIds: episodesIds,
          )).called(1);
    });
  });
}
