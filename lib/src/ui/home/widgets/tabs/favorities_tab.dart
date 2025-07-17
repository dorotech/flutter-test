import 'package:doro_tech/src/design_system/molecules/characters_card.dart';
import 'package:doro_tech/src/shared/utils/app_state.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../design_system/molecules/dialogs/warning_dialog.dart';
import '../../../../domain/models/character_model.dart';
import '../../../../routing/routes.dart';

class FavoritesTab extends StatelessWidget {
  final ValueNotifier<AppState<List<CharacterModel>>> favoriteCharactersState;
  final Function(int characterId) onUnFavorite;
  final VoidCallback removeAllFavorites;
  final VoidCallback onRefresh;

  const FavoritesTab({
    required this.favoriteCharactersState,
    required this.onUnFavorite,
    required this.removeAllFavorites,
    required this.onRefresh,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async{
        onRefresh();
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          _removeAllWidgetsMenu(context),
          const SizedBox(height: 16),
          Expanded(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(10),
              child: ValueListenableBuilder<AppState<List<CharacterModel>>>(
                valueListenable: favoriteCharactersState,
                builder: (_, state, __) {
                  if (state is LoadingState) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  }

                  if (state is ErrorState) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: const Center(
                        child: Text(
                          "Ops! Parece que algo não saiu como o esperado.",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }

                  if (state is SuccessState && state.data.isEmpty) {
                    return SizedBox(
                      height: MediaQuery.of(context).size.height * 0.5,
                      child: const Center(
                        child: Text(
                          "Nenhum favorito encontrado",
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  }

                  return LayoutBuilder(
                    builder: (context, constraints) {
                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: state.data.map<Widget>((character) {
                          return SizedBox(
                            width: 400,
                            height: 150,
                            child: CharactersCard(
                              characterModel: character,
                              onTapFavoriteIcon: (_) => onUnFavorite(character.id),
                              isFavorite: true,
                              onTapCard: () {
                                context.push(Routes.detail.path, extra: character);
                              },
                            ),
                          );
                        }).toList(),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _removeAllWidgetsMenu (BuildContext context){
   return Container(
      color: Theme.of(context).colorScheme.secondary,
      padding: const EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Seus personagens Favoritos',
            style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),
          ),
          TextButton(
            onPressed: () {
              WarningDialog.show(
                title: 'Limpar Favoritos',
                content: 'Deseja remover todos os favoritos?',
                onConfirm: removeAllFavorites,
              );
            },
            child: Text(
              'Limpar Todos',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ],
      ),
    );
  }
}