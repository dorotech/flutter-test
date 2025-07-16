import 'package:doro_tech/src/design_system/molecules/manual_pagination.dart';
import 'package:doro_tech/src/domain/enums/gender_enum.dart';
import 'package:doro_tech/src/domain/enums/status_enum.dart';
import 'package:doro_tech/src/ui/home/viewmodel/tabs/characters_tab_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/molecules/app_dropdown.dart';
import '../../../../design_system/molecules/characters_card.dart';
import '../../../../domain/models/character_model.dart';
import '../../../../routing/routes.dart';
import '../../../../shared/utils/validator.dart';

class CharactersTab extends StatelessWidget {
  final CharactersTabViewModel charactersTabViewModel;

  final List<int> favoriteCharactersId;
  final Function(int characterId) onFavorite;
  final Function(int characterId) onUnFavorite;

  const CharactersTab({
    required this.charactersTabViewModel,
    required this.favoriteCharactersId,
    required this.onFavorite,
    required this.onUnFavorite,

    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        charactersTabViewModel.charactersListController.reset();
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Form(
              key: charactersTabViewModel.formKey,
              child: TextFormField(
                controller: charactersTabViewModel.searchController,
                onEditingComplete: charactersTabViewModel.onChangeFilters,
                onChanged: (value) {
                  if (value.isEmpty) {
                    charactersTabViewModel.onChangeFilters();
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

            Row(
              children: [
                AppDropdown<GenderEnum>(
                  label: 'Genero',
                  value: charactersTabViewModel.selectedGender,
                  items: GenderEnum.values,
                  itemLabelBuilder: (gender) => gender.genderLabel,
                  onChanged: (newGender) {
                    if (newGender != null) {
                      charactersTabViewModel.selectedGender = newGender;
                      charactersTabViewModel.onChangeGenderFilter(newGender);
                    }
                  },
                ),
                const SizedBox(width: 16),
                AppDropdown<StatusEnum>(
                  label: 'Status',
                  value: charactersTabViewModel.selectedStatus,
                  items: StatusEnum.values,
                  itemLabelBuilder: (status) => status.statusLabel,
                  onChanged: (newStatus) {
                    if (newStatus != null) {
                      charactersTabViewModel.selectedStatus = newStatus;
                      charactersTabViewModel.onChangeStatusFilter(newStatus);
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 16),

            Expanded(
              flex: 15,
              child: ManualPagination<CharacterModel>(
                controller: charactersTabViewModel.charactersListController,
                itemBuilder: (context, character) {
                  return CharactersCard(
                    characterModel: character,
                    isFavorite: favoriteCharactersId.contains(character.id),
                    onTapIcon: (bool favorite) {
                      if (favorite) {
                        onFavorite(character.id);
                        return;
                      }
                      onUnFavorite(character.id);
                    },
                    onTap: () {
                      context.push(Routes.detail.path, extra: character);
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
