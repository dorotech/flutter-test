import 'package:mobx/mobx.dart';
import 'package:rick_and_morty_flutter/repositories/repository_interface.dart';
import '../models/character_model.dart';
import '../services/character_service.dart';

part 'character_viewmodel.g.dart';

class CharacterViewModel = _CharacterViewModel with _$CharacterViewModel;

abstract class _CharacterViewModel with Store {
  final CharacterRepositoryInterface _repository = CharacterRepositoryInterface.factory(
    CharacterService(),
  );

  @observable
  ObservableList<CharacterModel> characters = ObservableList<CharacterModel>();

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  @observable
  int currentPage = 1;

  @observable
  int totalPages = 1;

  @observable
  int pageSize = 20;

  @observable
  String nameFilter = '';

  @observable
  String statusFilter = '';

  @observable
  String speciesFilter = '';

  @observable
  String genderFilter = '';

  @computed
  bool get hasNextPage => currentPage < totalPages;

  @computed
  bool get hasPreviousPage => currentPage > 1;

  @computed
  List<CharacterModel> get paginatedCharacters {
    final startIndex = (currentPage - 1) * pageSize;
    final endIndex = (startIndex + pageSize).clamp(0, characters.length);
    return characters.sublist(startIndex, endIndex);
  }

  @action
  Future<void> loadCharacters({bool resetPage = false}) async {
    if (resetPage) {
      currentPage = 1;
      characters.clear();
    }

    isLoading = true;
    errorMessage = null;

    try {
      final response = await _repository.getAllCharacters(
        page: currentPage,
        name: nameFilter.isEmpty ? null : nameFilter,
        status: statusFilter.isEmpty ? null : statusFilter,
        species: speciesFilter.isEmpty ? null : speciesFilter,
        gender: genderFilter.isEmpty ? null : genderFilter,
      );

      if (resetPage) {
        characters.clear();
      }

      characters.addAll(response.results);
      totalPages = response.info.pages;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
    }
  }

  @action
  void setPageSize(int newPageSize) {
    pageSize = newPageSize;
    currentPage = 1;
  }

  @action
  void nextPage() {
    if (hasNextPage) {
      currentPage++;
      loadCharacters();
    }
  }

  @action
  void previousPage() {
    if (hasPreviousPage) {
      currentPage--;
      loadCharacters();
    }
  }

  @action
  void setNameFilter(String name) {
    nameFilter = name;
  }

  @action
  void setStatusFilter(String status) {
    statusFilter = status;
  }

  @action
  void setSpeciesFilter(String species) {
    speciesFilter = species;
  }

  @action
  void setGenderFilter(String gender) {
    genderFilter = gender;
  }

  @action
  void clearFilters() {
    nameFilter = '';
    statusFilter = '';
    speciesFilter = '';
    genderFilter = '';
    loadCharacters(resetPage: true);
  }

  @action
  void applyFilters() {
    loadCharacters(resetPage: true);
  }
}
