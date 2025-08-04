// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$CharacterViewModel on _CharacterViewModel, Store {
  Computed<bool>? _$hasNextPageComputed;

  @override
  bool get hasNextPage => (_$hasNextPageComputed ??= Computed<bool>(
    () => super.hasNextPage,
    name: '_CharacterViewModel.hasNextPage',
  )).value;
  Computed<bool>? _$hasPreviousPageComputed;

  @override
  bool get hasPreviousPage => (_$hasPreviousPageComputed ??= Computed<bool>(
    () => super.hasPreviousPage,
    name: '_CharacterViewModel.hasPreviousPage',
  )).value;
  Computed<List<CharacterModel>>? _$paginatedCharactersComputed;

  @override
  List<CharacterModel> get paginatedCharacters =>
      (_$paginatedCharactersComputed ??= Computed<List<CharacterModel>>(
        () => super.paginatedCharacters,
        name: '_CharacterViewModel.paginatedCharacters',
      )).value;

  late final _$charactersAtom = Atom(
    name: '_CharacterViewModel.characters',
    context: context,
  );

  @override
  ObservableList<CharacterModel> get characters {
    _$charactersAtom.reportRead();
    return super.characters;
  }

  @override
  set characters(ObservableList<CharacterModel> value) {
    _$charactersAtom.reportWrite(value, super.characters, () {
      super.characters = value;
    });
  }

  late final _$isLoadingAtom = Atom(
    name: '_CharacterViewModel.isLoading',
    context: context,
  );

  @override
  bool get isLoading {
    _$isLoadingAtom.reportRead();
    return super.isLoading;
  }

  @override
  set isLoading(bool value) {
    _$isLoadingAtom.reportWrite(value, super.isLoading, () {
      super.isLoading = value;
    });
  }

  late final _$errorMessageAtom = Atom(
    name: '_CharacterViewModel.errorMessage',
    context: context,
  );

  @override
  String? get errorMessage {
    _$errorMessageAtom.reportRead();
    return super.errorMessage;
  }

  @override
  set errorMessage(String? value) {
    _$errorMessageAtom.reportWrite(value, super.errorMessage, () {
      super.errorMessage = value;
    });
  }

  late final _$currentPageAtom = Atom(
    name: '_CharacterViewModel.currentPage',
    context: context,
  );

  @override
  int get currentPage {
    _$currentPageAtom.reportRead();
    return super.currentPage;
  }

  @override
  set currentPage(int value) {
    _$currentPageAtom.reportWrite(value, super.currentPage, () {
      super.currentPage = value;
    });
  }

  late final _$totalPagesAtom = Atom(
    name: '_CharacterViewModel.totalPages',
    context: context,
  );

  @override
  int get totalPages {
    _$totalPagesAtom.reportRead();
    return super.totalPages;
  }

  @override
  set totalPages(int value) {
    _$totalPagesAtom.reportWrite(value, super.totalPages, () {
      super.totalPages = value;
    });
  }

  late final _$pageSizeAtom = Atom(
    name: '_CharacterViewModel.pageSize',
    context: context,
  );

  @override
  int get pageSize {
    _$pageSizeAtom.reportRead();
    return super.pageSize;
  }

  @override
  set pageSize(int value) {
    _$pageSizeAtom.reportWrite(value, super.pageSize, () {
      super.pageSize = value;
    });
  }

  late final _$nameFilterAtom = Atom(
    name: '_CharacterViewModel.nameFilter',
    context: context,
  );

  @override
  String get nameFilter {
    _$nameFilterAtom.reportRead();
    return super.nameFilter;
  }

  @override
  set nameFilter(String value) {
    _$nameFilterAtom.reportWrite(value, super.nameFilter, () {
      super.nameFilter = value;
    });
  }

  late final _$statusFilterAtom = Atom(
    name: '_CharacterViewModel.statusFilter',
    context: context,
  );

  @override
  String get statusFilter {
    _$statusFilterAtom.reportRead();
    return super.statusFilter;
  }

  @override
  set statusFilter(String value) {
    _$statusFilterAtom.reportWrite(value, super.statusFilter, () {
      super.statusFilter = value;
    });
  }

  late final _$speciesFilterAtom = Atom(
    name: '_CharacterViewModel.speciesFilter',
    context: context,
  );

  @override
  String get speciesFilter {
    _$speciesFilterAtom.reportRead();
    return super.speciesFilter;
  }

  @override
  set speciesFilter(String value) {
    _$speciesFilterAtom.reportWrite(value, super.speciesFilter, () {
      super.speciesFilter = value;
    });
  }

  late final _$genderFilterAtom = Atom(
    name: '_CharacterViewModel.genderFilter',
    context: context,
  );

  @override
  String get genderFilter {
    _$genderFilterAtom.reportRead();
    return super.genderFilter;
  }

  @override
  set genderFilter(String value) {
    _$genderFilterAtom.reportWrite(value, super.genderFilter, () {
      super.genderFilter = value;
    });
  }

  late final _$loadCharactersAsyncAction = AsyncAction(
    '_CharacterViewModel.loadCharacters',
    context: context,
  );

  @override
  Future<void> loadCharacters({bool resetPage = false}) {
    return _$loadCharactersAsyncAction.run(
      () => super.loadCharacters(resetPage: resetPage),
    );
  }

  late final _$_CharacterViewModelActionController = ActionController(
    name: '_CharacterViewModel',
    context: context,
  );

  @override
  void setPageSize(int newPageSize) {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.setPageSize',
    );
    try {
      return super.setPageSize(newPageSize);
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void nextPage() {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.nextPage',
    );
    try {
      return super.nextPage();
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void previousPage() {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.previousPage',
    );
    try {
      return super.previousPage();
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setNameFilter(String name) {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.setNameFilter',
    );
    try {
      return super.setNameFilter(name);
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setStatusFilter(String status) {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.setStatusFilter',
    );
    try {
      return super.setStatusFilter(status);
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setSpeciesFilter(String species) {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.setSpeciesFilter',
    );
    try {
      return super.setSpeciesFilter(species);
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void setGenderFilter(String gender) {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.setGenderFilter',
    );
    try {
      return super.setGenderFilter(gender);
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void clearFilters() {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.clearFilters',
    );
    try {
      return super.clearFilters();
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void applyFilters() {
    final _$actionInfo = _$_CharacterViewModelActionController.startAction(
      name: '_CharacterViewModel.applyFilters',
    );
    try {
      return super.applyFilters();
    } finally {
      _$_CharacterViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
characters: ${characters},
isLoading: ${isLoading},
errorMessage: ${errorMessage},
currentPage: ${currentPage},
totalPages: ${totalPages},
pageSize: ${pageSize},
nameFilter: ${nameFilter},
statusFilter: ${statusFilter},
speciesFilter: ${speciesFilter},
genderFilter: ${genderFilter},
hasNextPage: ${hasNextPage},
hasPreviousPage: ${hasPreviousPage},
paginatedCharacters: ${paginatedCharacters}
    ''';
  }
}
