import 'package:doro_tech/src/data/repository/characters/characters_repository.dart';
import 'package:doro_tech/src/data/repository/characters/characters_repository_impl.dart';

import 'package:get_it/get_it.dart';

import 'favorites/favorites_repository.dart';
import 'favorites/favorites_repository_impl.dart';

class RepositoryModule {
  static void injections() {
    GetIt.instance.registerLazySingleton<ICharactersRepository>(
      () => CharactersRepositoryImpl(charactersService: GetIt.I()),
    );
    GetIt.instance.registerLazySingleton<IFavoritesRepository>(
      () => FavoritesRepositoryImpl(favoritesService: GetIt.I()),
    );
  }
}
