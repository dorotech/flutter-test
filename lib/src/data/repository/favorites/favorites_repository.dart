import '../../../shared/utils/app_error.dart';
import 'package:result_dart/result_dart.dart';

abstract class IFavoritesRepository {
  Future<ResultDart<bool, AppError>> saveFavoriteId ({required int characterId});

  Future<ResultDart<bool, AppError>> deleteFavoriteId ({required int characterId});

  Future<ResultDart<List<int>, AppError>> getFavoriteIds();

  Future<ResultDart<bool, AppError>> deleteAllFavoriteIds();
}
