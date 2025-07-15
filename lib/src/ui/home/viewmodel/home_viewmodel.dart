import 'package:doro_tech/src/data/repository/characters/characters_repository.dart';
import 'package:doro_tech/src/shared/controllers/manual_pagination_controller.dart';
import 'package:flutter/material.dart';

import '../../../design_system/molecules/dialogs/info_dialog.dart';
import '../../../domain/models/character_model.dart';
import '../../../shared/pagination/paginated_response.dart';
import '../../../shared/pagination/pagination.dart';
import '../../../shared/utils/app_error.dart';

import 'package:result_dart/result_dart.dart';

class HomeViewModel {
  final ICharactersRepository charactersRepository;

  late ManualPaginationController<CharacterModel> charactersListController;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController searchController = TextEditingController();

  HomeViewModel({required this.charactersRepository}) {
    charactersListController = ManualPaginationController<CharacterModel>(
      itemsPerPage: 20,
      fetchPage: getCharacters,
    );
  }

  Future<PaginatedResponse<CharacterModel>?> getCharacters({
    Pagination? pagination,
  }) async {
    final ResultDart<PaginatedResponse<CharacterModel>, AppError> result =
        await charactersRepository.getCharacters(
          pagination: pagination ?? Pagination(),
          //name: TextEditingController.text,
        );

    result.fold((_) {}, (error) {
      InfoDialog.show(
        title: "Erro ao listar personagens",
        content: error.message,
      );
    });

    return result.getOrNull();
  }

  void onClearSearchField() {
    charactersListController.reset();
  }
}
