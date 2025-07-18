import 'package:doro_tech/src/ui/home/widgets/tabs/characters_tab.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import '../viewmodel/home_viewmodel.dart';
import '../viewmodel/tabs/characters_tab_viewmodel.dart';
import 'tabs/favorities_tab.dart';

class HomeScreen extends StatefulWidget {
  final HomeViewModel homeViewModel;

  const HomeScreen({required this.homeViewModel, super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late final CharactersTabViewModel charactersTabViewModel;
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    charactersTabViewModel = GetIt.I<CharactersTabViewModel>();
    _tabController = TabController(length: 2, vsync: this);
    widget.homeViewModel.getFavoritesCharacters();
  }

  @override
  void dispose() {
    _tabController.dispose();
    widget.homeViewModel.favoritesCharactersState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DoroTech'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: widget.homeViewModel.changeThemeMode
          ),
          const SizedBox(width: 20),
        ],
      ),
      body: Column(
        children: [
          Container(
            color: Theme.of(context).colorScheme.surface,
            child: TabBar(
              controller: _tabController,
              dividerColor: Theme.of(context).colorScheme.onSurface.withAlpha(51),
              labelColor: Theme.of(context).colorScheme.onSurface,
              unselectedLabelColor: Theme.of(context).colorScheme.onSurface.withAlpha(51),
              tabs: const [
                Tab(icon: Icon(Icons.people_alt), text: 'Personagens'),
                Tab(icon: Icon(Icons.favorite), text: 'Favoritos'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                CharactersTab(
                  charactersTabViewModel: charactersTabViewModel,
                  favoriteCharactersId: widget.homeViewModel
                      .favoritesCharactersIdsList,
                  onFavorite: (int characterId) {
                    widget.homeViewModel.saveLocalFavoriteCharacterId(
                      characterId: characterId,
                    );
                  },
                  onUnFavorite: (int characterId) {
                    widget.homeViewModel.deleteLocalFavoriteCharacterId(
                      characterId: characterId,
                    );
                  },
                ),
                FavoritesTab(
                  favoriteCharactersState: widget.homeViewModel.favoritesCharactersState,
                  onUnFavorite: (int characterId) {
                    widget.homeViewModel.deleteLocalFavoriteCharacterId(
                      characterId: characterId,
                    );
                  },
                  removeAllFavorites: widget.homeViewModel.deleteAllLocalFavoritesCharactersIds,
                  onRefresh: () => widget.homeViewModel.getFavoritesCharacters(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}