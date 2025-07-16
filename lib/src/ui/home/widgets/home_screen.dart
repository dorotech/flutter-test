import 'package:doro_tech/src/ui/home/widgets/tabs/character_tab.dart';
import 'package:flutter/material.dart';

import '../viewmodel/home_viewmodel.dart';
import 'tabs/favorities_tab.dart';

class HomeScreen extends StatefulWidget {
  final HomeViewModel homeViewModel;

  const HomeScreen({required this.homeViewModel, super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    widget.homeViewModel.getFavoritesCharacters();
  }

  @override
  void dispose() {
    _tabController.dispose();
    widget.homeViewModel.charactersListController.dispose();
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
                  charactersListController: widget.homeViewModel
                      .charactersListController,
                  formKey: widget.homeViewModel.formKey,
                  searchController: widget.homeViewModel.searchController,
                  onSearch: widget.homeViewModel.onChangeFilters,
                  onClearSearchField: widget.homeViewModel.onChangeFilters,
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
                  onChangeGenderFilter: widget.homeViewModel.onChangeGenderFilter,
                  onChangeStatusFilter: widget.homeViewModel.onChangeStatusFilter,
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