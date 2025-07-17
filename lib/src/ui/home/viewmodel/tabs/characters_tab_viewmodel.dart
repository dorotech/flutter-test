import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../../../data/repository/characters/characters_repository.dart';
import '../../../../data/repository/favorites/favorites_repository.dart';
import '../../../../design_system/molecules/dialogs/info_dialog.dart';
import '../../../../domain/enums/gender_enum.dart';
import '../../../../domain/enums/status_enum.dart';
import '../../../../domain/models/character_model.dart';
import '../../../../shared/controllers/manual_pagination_controller.dart';
import '../../../../shared/pagination/paginated_response.dart';
import '../../../../shared/pagination/pagination.dart';
import '../../../../shared/utils/app_error.dart';

class CharactersTabViewModel {
  final ICharactersRepository charactersRepository;
  final IFavoritesRepository favoritesRepository;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController searchController = TextEditingController();

  late ManualPaginationController<CharacterModel> charactersListController;

  PaginatedResponse<CharacterModel>? noFilterCache;

  GenderEnum selectedGender = GenderEnum.all;
  StatusEnum selectedStatus = StatusEnum.all;

  CharactersTabViewModel({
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

  void onChangeGenderFilter(GenderEnum currentSelectedGEnder) {
    selectedGender = currentSelectedGEnder;
    onChangeFilters();
  }

  void onChangeStatusFilter(StatusEnum currentSelectedStatus) {
    selectedStatus = currentSelectedStatus;
    onChangeFilters();
  }

  void onChangeFilters() {
    final isNoFilter = searchController.text.isEmpty &&
        selectedGender == GenderEnum.all &&
        selectedStatus == StatusEnum.all;

    if (isNoFilter) {
      if (noFilterCache != null) {
        charactersListController
          ..cachedData = noFilterCache!
          ..currentPage = 1
          ..updateCurrentPageData();
        noFilterCache = null;
      }
      return;
    }

    if(charactersListController.cachedData.data.isNotEmpty){
      noFilterCache ??= charactersListController.cachedData;
    }

    charactersListController.reset();
  }
}
