import '../../service/favorites/favorites_service.dart';
import 'favorites_repository.dart';

class FavoritesRepositoryImpl implements IFavoritesRepository {
  final IFavoritesService favoritesService;

  FavoritesRepositoryImpl({required this.favoritesService});
}
