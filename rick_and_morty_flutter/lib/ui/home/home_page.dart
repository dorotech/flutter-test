import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:rick_and_morty_flutter/viewmodels/character_viewmodel.dart';

import '../../utils/constrants.dart';
import '../../utils/responsivity.dart';
import '../../widgets/character_card_widget.dart';
import '../../widgets/filter_widget.dart';
import '../../widgets/pagination_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final CharacterViewModel _characterViewModel = CharacterViewModel();
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _characterViewModel.loadCharacters(resetPage: true);
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text(
                'Personagens',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              centerTitle: true,
            ),
          ),
          SliverToBoxAdapter(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Padding(
                padding: Responsivity.getPadding(context),
                child: Column(
                  spacing: AppSizes.paddingMedium,
                  children: [
                    Observer(
                      builder: (_) => FilterWidget(
                        nameFilter: _characterViewModel.nameFilter,
                        statusFilter: _characterViewModel.statusFilter,
                        speciesFilter: _characterViewModel.speciesFilter,
                        genderFilter: _characterViewModel.genderFilter,
                        onNameChanged: _characterViewModel.setNameFilter,
                        onStatusChanged: _characterViewModel.setStatusFilter,
                        onSpeciesChanged: _characterViewModel.setSpeciesFilter,
                        onGenderChanged: _characterViewModel.setGenderFilter,
                        onApplyFilters: _characterViewModel.applyFilters,
                        onClearFilters: _characterViewModel.clearFilters,
                      ),
                    ),
                    Observer(
                      builder: (_) {
                        if (_characterViewModel.isLoading &&
                            _characterViewModel.characters.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.all(AppSizes.paddingXLarge),
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                        if (_characterViewModel.errorMessage != null) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSizes.paddingXLarge),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.error_outline,
                                    size: 64,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: AppSizes.paddingMedium),
                                  Text(
                                    'Opa! Algo deu errado :(',
                                    style: Theme.of(context).textTheme.headlineSmall,
                                  ),
                                  const SizedBox(height: AppSizes.paddingSmall),
                                  Text(
                                    _characterViewModel.errorMessage!,
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Colors.grey[600],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: AppSizes.paddingMedium),
                                  ElevatedButton(
                                    onPressed: () => _characterViewModel.loadCharacters(resetPage: true),
                                    child: const Text('Buscar'),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        if (_characterViewModel.characters.isEmpty) {
                          return Center(
                            child: Padding(
                              padding: const EdgeInsets.all(AppSizes.paddingXLarge),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.search_off,
                                    size: 64,
                                    color: Colors.grey[400],
                                  ),
                                  const SizedBox(height: AppSizes.paddingMedium),
                                  Text(
                                    'Nenhum personagem encontrado',
                                    style: Theme.of(context).textTheme.headlineSmall,
                                  ),
                                  const SizedBox(height: AppSizes.paddingSmall),
                                  Text(
                                    'Tente ajustar os filtros novamente',
                                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }

                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: Responsivity.getCrossAxisCount(context),
                            childAspectRatio: Responsivity.getChildAspectRatio(context),
                            crossAxisSpacing: AppSizes.paddingSmall,
                            mainAxisSpacing: AppSizes.paddingSmall,
                          ),
                          itemCount: _characterViewModel.paginatedCharacters.length,
                          itemBuilder: (context, index) {
                            final character = _characterViewModel.paginatedCharacters[index];
                            return AnimatedScale(
                              scale: 1.0,
                              duration: Duration(milliseconds: 200 + (index * 50)),
                              child: CharacterCard(character: character),
                            );
                          },
                        );
                      },
                    ),
                    Observer(
                      builder: (_) => _characterViewModel.characters.isNotEmpty
                          ? PaginationWidget(
                        currentPage: _characterViewModel.currentPage,
                        totalPages: _characterViewModel.totalPages,
                        pageSize: _characterViewModel.pageSize,
                        hasNextPage: _characterViewModel.hasNextPage,
                        hasPreviousPage: _characterViewModel.hasPreviousPage,
                        onNextPage: _characterViewModel.nextPage,
                        onPreviousPage: _characterViewModel.previousPage,
                        onPageSizeChanged: (size) {
                          _characterViewModel.setPageSize(size);
                          _characterViewModel.loadCharacters(resetPage: true);
                        },
                      )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}