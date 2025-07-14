import 'package:doro_tech/src/ui/detail/viewmodel/detail_viewmodel.dart';
import 'package:get_it/get_it.dart';

class DetailModule {
  static void injections() {
    GetIt.instance.registerLazySingleton(() => DetailViewModel());
  }
}
