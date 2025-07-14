import 'package:doro_tech/src/data/service/characters/characters_service.dart';
import 'package:get_it/get_it.dart';

import 'characters/characters_service_impl.dart';

import 'favorites/favorites_service.dart';
import 'favorites/favorites_service_impl.dart';

class ServiceModule {
  static void injections() {
    GetIt.instance.registerLazySingleton<ICharactersService>(
      () => CharactersServiceImpl(GetIt.I()),
    );
    GetIt.instance.registerLazySingleton<IFavoritesService>(
      () => FavoritesServiceImpl(GetIt.I()),
    );
  }
}
