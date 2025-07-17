import 'package:doro_tech/src/ui/home/viewmodel/home_viewmodel.dart';
import 'package:doro_tech/src/ui/home/viewmodel/tabs/characters_tab_viewmodel.dart';
import 'package:get_it/get_it.dart';

class HomeModule {
  static void injections() {
    GetIt.instance.registerLazySingleton(
      () => HomeViewModel(
        charactersRepository: GetIt.I(),
        favoritesRepository: GetIt.I(),
        themeRepository: GetIt.I(),
      ),
    );

    GetIt.instance.registerLazySingleton(
      () => CharactersTabViewModel(
        charactersRepository: GetIt.I(),
        favoritesRepository: GetIt.I(),
      ),
    );
  }
}
