import '../../../shared/utils/app_error.dart';
import '../../service/favorites/favorites_service.dart';
import 'favorites_repository.dart';
import 'package:result_dart/result_dart.dart';

class FavoritesRepositoryImpl implements IFavoritesRepository {
  final IFavoritesService favoritesService;

  FavoritesRepositoryImpl({required this.favoritesService});

  @override
  Future<ResultDart<bool, AppError>> saveFavoriteId({required int characterId}) {
    return favoritesService.saveFavoriteId(characterId: characterId);
  }

  @override
  Future<ResultDart<bool, AppError>> deleteFavoriteId({required int characterId}) {
    return favoritesService.deleteFavoriteId(characterId: characterId);
  }

  @override
  Future<ResultDart<List<int>, AppError>> getFavoriteIds() {
    return favoritesService.getFavoriteIds();
  }

  @override
  Future<ResultDart<bool, AppError>> deleteAllFavoriteIds() {
    return favoritesService.deleteAllFavoriteIds();
  }
}
