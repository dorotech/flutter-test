import 'package:doro_tech/src/design_system/molecules/manual_pagination.dart';
import 'package:doro_tech/src/shared/controllers/manual_pagination_controller.dart';
import 'package:flutter/material.dart';

import '../../../../design_system/molecules/characters_card.dart';
import '../../../../domain/models/character_model.dart';
import '../../../../shared/utils/validator.dart';

class CharactersTab extends StatelessWidget {
  final ManualPaginationController<CharacterModel> charactersListController;

  final GlobalKey<FormState> formKey;
  final TextEditingController searchController;
  final VoidCallback onSearch;
  final VoidCallback onClearSearchField;

  final List<int> favoriteCharactersId;
  final Function(int characterId) onFavorite;
  final Function(int characterId) onUnFavorite;

  const CharactersTab({
    required this.charactersListController,
    required this.formKey,
    required this.searchController,
    required this.onSearch,
    required this.onClearSearchField,

    required this.favoriteCharactersId,
    required this.onFavorite,
    required this.onUnFavorite,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        charactersListController.reset();
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Form(
              key: formKey,
              child: TextFormField(
                controller: searchController,
                onEditingComplete: onSearch,
                onChanged: (value) {
                  if (value.isEmpty) {
                    onClearSearchField();
                  }
                },
                decoration: InputDecoration(
                  hintText: 'Pesquisar personagens...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                validator: (value) {
                  return Validator(value)
                      .isNotEmpty(
                    message: 'Digite o nome do personagem para pesquisar',
                  )
                      .hasMinimumCharacters(charactersAmount: 2)
                      .validate();
                },
              ),
            ),

            const SizedBox(height: 16),

            Expanded(
              flex: 15,
              child: ManualPagination<CharacterModel>(
                controller: charactersListController,
                itemBuilder: (context, value) {
                  return CharactersCard(
                    characterModel: value,
                    isFavorite: favoriteCharactersId.contains(value.id),
                    onTapIcon: (bool favorite) {
                      if (favorite) {
                        onFavorite(value.id);
                        return;
                      }
                      onUnFavorite(value.id);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
