import '../../../shared/utils/app_error.dart';
import '../../service/favorites/favorites_service.dart';
import 'favorites_repository.dart';
import 'package:result_dart/result_dart.dart';

class FavoritesRepositoryImpl implements IFavoritesRepository {
  final IFavoritesService favoritesService;

  FavoritesRepositoryImpl({required this.favoritesService});

  @override
  Future<ResultDart<bool, AppError>> saveFavorite({required int characterId}) {
    return favoritesService.saveFavorite(characterId: characterId);
  }

  @override
  Future<ResultDart<bool, AppError>> deleteFavorite({required int characterId}) {
    return favoritesService.deleteFavorite(characterId: characterId);
  }

  @override
  Future<ResultDart<List<int>, AppError>> getFavorites() {
    return favoritesService.getFavorites();
  }

  @override
  Future<ResultDart<bool, AppError>> deleteAllFavorite() {
    return favoritesService.deleteAllFavorite();
  }
}
