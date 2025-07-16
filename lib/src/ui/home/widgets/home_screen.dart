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
    widget.homeViewModel.favoritesCharactersStatus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('DoroTech'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            indicatorColor: Colors.white,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey.withOpacity(.5),
            tabs: const [
              Tab(icon: Icon(Icons.monetization_on), text: 'Personagens'),
              Tab(icon: Icon(Icons.favorite), text: 'Favoritos'),
            ],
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
                  favoriteCharactersState: widget.homeViewModel.favoritesCharactersStatus,
                  onUnFavorite: (int characterId) {
                    widget.homeViewModel.deleteLocalFavoriteCharacterId(
                      characterId: characterId,
                    );
                  },
                  removeAllFavorites: widget.homeViewModel.deleteAllLocalFavoritesCharactersIds,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}