import '../../../domain/models/episode_model.dart';

import '../../../shared/utils/app_error.dart';
import 'package:result_dart/result_dart.dart';

abstract class IEpisodesRepository {
  Future<ResultDart<List<EpisodeModel>, AppError>> getEpisodesByIds({
    required List<int> episodesIds,
  });
}
