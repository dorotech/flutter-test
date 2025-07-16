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

  const FavoritesTab({
    required this.favoriteCharactersState,
    required this.onUnFavorite,
    required this.removeAllFavorites,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {},
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Container(
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Seus personagens Favoritos'),
                    TextButton(
                      onPressed: () {
                        WarningDialog.show(
                          title: 'Limpar Favoritos',
                          content: 'Deseja remover todos os favoritos?',
                          onConfirm: removeAllFavorites,
                        );
                      },
                      child: const Text('Limpar Todos'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ValueListenableBuilder<AppState<List<CharacterModel>>>(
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
                        final maxWidth = constraints.maxWidth;
                        const double itemMinWidth = 500;

                        int columns = (maxWidth / itemMinWidth).floor();
                        if (columns < 1) columns = 1;

                        final double itemWidth = maxWidth / columns - 8;

                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: state.data.map<Widget>((character) {
                            return SizedBox(
                              width: itemWidth,
                              height: 250,
                              child: CharactersCard(
                                characterModel: character,
                                onTapIcon: (_) => onUnFavorite(character.id),
                                isFavorite: true,
                                onTap: () {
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
