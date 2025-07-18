import 'package:doro_tech/src/data/repository/characters/characters_repository.dart';
import 'package:doro_tech/src/data/repository/theme/theme_repository.dart';
import 'package:flutter/material.dart';

import '../../../../main.dart';
import '../../../data/repository/favorites/favorites_repository.dart';
import '../../../design_system/molecules/dialogs/app_snackbar.dart';
import '../../../design_system/molecules/dialogs/info_dialog.dart';

import '../../../domain/models/character_model.dart';

import '../../../shared/utils/app_error.dart';

import 'package:result_dart/result_dart.dart';

import '../../../shared/utils/app_state.dart';

class HomeViewModel {
  final ICharactersRepository charactersRepository;
  final IFavoritesRepository favoritesRepository;
  final IThemeRepository themeRepository;

  final ValueNotifier<AppState<List<CharacterModel>>>
  favoritesCharactersState = ValueNotifier<AppState<List<CharacterModel>>>(
    LoadingState(),
  );
  final List<int> favoritesCharactersIdsList = [];

  HomeViewModel({
    required this.charactersRepository,
    required this.favoritesRepository,
    required this.themeRepository,
  });

  Future<void> getFavoritesCharacters() async {
    favoritesCharactersState.value = LoadingState();

    await _getLocalFavoritesCharactersId();

    if (favoritesCharactersIdsList.isEmpty) {
      favoritesCharactersState.value = SuccessState(data: []);
      return;
    }

    final ResultDart<List<CharacterModel>, AppError> result =
        await charactersRepository.getFavoriteCharacters(
          charactersIds: favoritesCharactersIdsList,
        );

    result.fold(
      (favoriteCharacters) {
        favoritesCharactersState.value = SuccessState(
          data: favoriteCharacters,
        );
      },
      (error) {
        favoritesCharactersState.value = ErrorState(message: error.message);
        InfoDialog.show(
          title: "Erro ao consultar personagens favoritos",
          content: error.message,
        );
      },
    );
  }

  Future<void> _getLocalFavoritesCharactersId() async {
    final ResultDart<List<int>, AppError> result = await favoritesRepository
        .getFavoriteIds();

    result.fold(
      (favoritesCharactersIds) {
        favoritesCharactersIdsList.clear();
        favoritesCharactersIdsList.addAll(favoritesCharactersIds);
      },
      (error) {
        InfoDialog.show(
          title: "Erro ao consultar Personagens favoritas",
          content: "Algo deu errado ao consultar personagens favoritas",
        );
      },
    );
  }

  Future<void> saveLocalFavoriteCharacterId({required int characterId}) async {
    final ResultDart<bool, AppError> result = await favoritesRepository
        .saveFavoriteId(characterId: characterId);

    result.fold(
      (isSuccess) async {
        getFavoritesCharacters();
        AppSnackBar.show(message: 'Personagem adicionado aos favoritos!');
      },
      (error) {
        InfoDialog.show(
          title: "Erro ao favotitar personagem",
          content: "Algo deu errado ao favoritar o personagem",
        );
      },
    );
  }

  Future<void> deleteLocalFavoriteCharacterId({
    required int characterId,
  }) async {
    final ResultDart<bool, AppError> result = await favoritesRepository
        .deleteFavoriteId(characterId: characterId);

    result.fold(
      (isSuccess) async {
        getFavoritesCharacters();
        AppSnackBar.show(message: 'Personagem removido dos favoritos!');
      },
      (error) {
        InfoDialog.show(
          title: "Erro ao deletar personagem",
          content: "Algo deu errado ao desfavoritar o personagem",
        );
      },
    );
  }

  Future<void> deleteAllLocalFavoritesCharactersIds() async {
    final ResultDart<bool, AppError> result = await favoritesRepository
        .deleteAllFavoriteIds();

    result.fold(
      (isSuccess) async {
        getFavoritesCharacters();
        AppSnackBar.show(message: 'Todos os favoritos foram removidos!');
      },
      (error) {
        InfoDialog.show(
          title: "Erro ao remover todos favoritos",
          content: "Algo deu errado ao remover todos favoritos",
        );
      },
    );
  }

  void changeThemeMode() {
    final newThemeMode = themeNotifier.value == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;

    themeNotifier.value = newThemeMode;
    saveThemeMode(theme: newThemeMode);
  }

  Future<void> saveThemeMode({required ThemeMode theme}) async {
    await themeRepository.saveThemeMode(theme);
  }
}
