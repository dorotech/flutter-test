import 'package:doro_tech/src/domain/models/episode_model.dart';

import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:result_dart/src/result_dart_base.dart';

import '../../service/episodes/episodes_service.dart';
import 'episodes_repository.dart';

class EpisodesRepositoryImpl implements IEpisodesRepository {
  final IEpisodesService episodesService;

  EpisodesRepositoryImpl({required this.episodesService});

  @override
  Future<ResultDart<List<EpisodeModel>, AppError>> getEpisodesByIds({
    required List<int> episodesIds,
  }) {
    return episodesService.getEpisodesByIds(episodesIds: episodesIds);
  }
}
