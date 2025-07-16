import 'package:doro_tech/src/data/repository/characters/characters_repository.dart';
import 'package:doro_tech/src/shared/controllers/manual_pagination_controller.dart';
import 'package:flutter/material.dart';

import '../../../data/repository/favorites/favorites_repository.dart';
import '../../../design_system/molecules/dialogs/app_snackbar.dart';
import '../../../design_system/molecules/dialogs/info_dialog.dart';
import '../../../domain/enums/gender_enum.dart';
import '../../../domain/enums/status_enum.dart';
import '../../../domain/models/character_model.dart';
import '../../../shared/pagination/paginated_response.dart';
import '../../../shared/pagination/pagination.dart';
import '../../../shared/utils/app_error.dart';

import 'package:result_dart/result_dart.dart';

import '../../../shared/utils/app_state.dart';

class HomeViewModel {
  final ICharactersRepository charactersRepository;
  final IFavoritesRepository favoritesRepository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController searchController = TextEditingController();

  late ManualPaginationController<CharacterModel> charactersListController;

  final ValueNotifier<AppState<List<CharacterModel>>> favoritesCharactersStatus =
      ValueNotifier<AppState<List<CharacterModel>>>(LoadingState());
  final List<int> favoritesCharactersIdsList = [];

  PaginatedResponse<CharacterModel>? noFilterCache;

  GenderEnum selectedGender = GenderEnum.all;
  StatusEnum selectedStatus = StatusEnum.all;

  HomeViewModel({
    required this.charactersRepository,
    required this.favoritesRepository,
  }) {
    charactersListController = ManualPaginationController<CharacterModel>(
      itemsPerPage: 20,
      fetchPage: getCharacters,
      availableDisplayLimits: [5, 10, 20],
    );
  }

  Future<PaginatedResponse<CharacterModel>?> getCharacters({
    Pagination? pagination,
  }) async {

    final ResultDart<PaginatedResponse<CharacterModel>, AppError> result =
        await charactersRepository.getCharacters(
          pagination: pagination ?? Pagination(),
          name: searchController.text,
          gender: selectedGender,
          status: selectedStatus,
        );

    result.fold((_) {}, (error) {
      InfoDialog.show(
        title: "Erro ao listar personagens",
        content: error.message,
      );
    });

    return result.getOrNull();
  }

  Future<void> getFavoritesCharacters() async {
    favoritesCharactersStatus.value = LoadingState();

    await _getLocalFavoritesCharactersId();

    if (favoritesCharactersIdsList.isEmpty) {
      favoritesCharactersStatus.value = SuccessState(data: []);
      return;
    }

    final ResultDart<List<CharacterModel>, AppError> result =
        await charactersRepository.getFavoriteCharacters(
          charactersIds: favoritesCharactersIdsList,
        );

    result.fold(
      (favoriteCharacters) {
        favoritesCharactersStatus.value = SuccessState(
          data: favoriteCharacters,
        );
      },
      (error) {
        favoritesCharactersStatus.value = ErrorState(message: error.message);
        InfoDialog.show(
          title: "Erro ao consultar personagens favoritos",
          content: error.message,
        );
      },
    );
  }

  Future<void> _getLocalFavoritesCharactersId() async {
    final ResultDart<List<int>, AppError> result = await favoritesRepository
        .getFavorites();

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
        .saveFavorite(characterId: characterId);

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
        .deleteFavorite(characterId: characterId);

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
        .deleteAllFavorite();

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

  void onChangeGenderFilter (GenderEnum currentSelectedGEnder){
    selectedGender = currentSelectedGEnder;
    onChangeFilters();
  }

  void onChangeStatusFilter (StatusEnum currentSelectedStatus){
    selectedStatus = currentSelectedStatus;
    onChangeFilters();
  }

  void onChangeFilters() {
    if(searchController.text.isEmpty && selectedGender == GenderEnum.all && selectedStatus == StatusEnum.all){
      if(noFilterCache != null){
        charactersListController.cachedData = noFilterCache!;
        charactersListController.currentPage = 1;
        noFilterCache = null;
        charactersListController.updateCurrentPageData();
      }
      return;
    }

    noFilterCache ??= charactersListController.cachedData;
    charactersListController.reset();
  }
}
