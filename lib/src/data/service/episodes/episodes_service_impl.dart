import 'package:dio/dio.dart';
import 'package:doro_tech/src/domain/models/episode_model.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:result_dart/src/result_dart_base.dart';

import '../../../shared/utils/logger.dart';
import 'episodes_service.dart';

class EpisodesServiceImpl implements IEpisodesService {
  final Dio _dio;

  EpisodesServiceImpl(this._dio);

  @override
  Future<ResultDart<List<EpisodeModel>, AppError>> getEpisodesByIds({
    required List<int> episodesIds,
  }) async {
    try {
      final Response response = await _dio.get(
        'https://rickandmortyapi.com/api/episode/$episodesIds',
      );

      if (response.statusCode == 200) {
        final List<EpisodeModel> episodes = (response.data as List).map((
          episode,
        ) {
          return EpisodeModel.fromJson(episode);
        }).toList();

        return Success(episodes);
      }

      Log.error(
        "Erro ao consultar episódios. Server error: ${response.statusMessage}",
      );

      return Failure(
        AppError(
          message:
              "Erro ao consultar episódios. Server error: ${response.statusMessage}",
          type: AppErrorType.server,
        ),
      );
    } on DioException catch (e) {
      Log.error("Erro de rede Dio: ${e.message}");
      return Failure(
        AppError(
          message: "Erro de rede Dio: ${e.message}",
          type: AppErrorType.network,
        ),
      );
    } catch (e) {
      Log.error("Erro inesperado: $e");
      return Failure(
        AppError(message: "Erro inesperado: $e", type: AppErrorType.local),
      );
    }
  }
}
