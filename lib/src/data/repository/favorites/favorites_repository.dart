import '../../../shared/utils/app_error.dart';
import 'package:result_dart/result_dart.dart';

abstract class IFavoritesRepository {
  Future<ResultDart<bool, AppError>> saveFavorite ({required int characterId});

  Future<ResultDart<bool, AppError>> deleteFavorite ({required int characterId});

  Future<ResultDart<List<int>, AppError>> getFavorites();

  Future<ResultDart<bool, AppError>> deleteAllFavorite();
}
