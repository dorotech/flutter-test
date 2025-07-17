import 'package:doro_tech/src/data/repository/characters/characters_repository.dart';
import 'package:doro_tech/src/data/repository/characters/characters_repository_impl.dart';
import 'package:doro_tech/src/data/repository/episodes/episodes_repository_impl.dart';
import 'package:doro_tech/src/data/repository/theme/theme_repository.dart';
import 'package:doro_tech/src/data/repository/theme/theme_repository_impl.dart';

import 'package:get_it/get_it.dart';

import 'episodes/episodes_repository.dart';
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
    GetIt.instance.registerLazySingleton<IEpisodesRepository>(
      () => EpisodesRepositoryImpl(episodesService: GetIt.I()),
    );
    GetIt.instance.registerLazySingleton<IThemeRepository>(
      () => ThemeRepositoryImpl(themeService: GetIt.I()),
    );
  }
}
