import 'package:doro_tech/src/data/repository/episodes/episodes_repository.dart';
import 'package:doro_tech/src/domain/models/episode_model.dart';
import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../../design_system/molecules/dialogs/info_dialog.dart';
import '../../../shared/utils/app_error.dart';
import '../../../shared/utils/app_state.dart';

class DetailViewModel {
  final IEpisodesRepository episodesRepository;

  DetailViewModel({required this.episodesRepository});

  final ValueNotifier<AppState<List<EpisodeModel>>> episodesStatus =
      ValueNotifier<AppState<List<EpisodeModel>>>(LoadingState());

  Future<void> getEpisodes({required List<int> episodesIds}) async {
    episodesStatus.value = LoadingState();

    final ResultDart<List<EpisodeModel>, AppError> result =
        await episodesRepository.getEpisodesByIds(episodesIds: episodesIds);

    result.fold(
      (episodes) {
        episodesStatus.value = SuccessState(data: episodes);
      },
      (error) {
        episodesStatus.value = ErrorState(message: error.message);
        InfoDialog.show(
          title: "Erro ao consultar episódios",
          content: error.message,
        );
      },
    );
  }
}
