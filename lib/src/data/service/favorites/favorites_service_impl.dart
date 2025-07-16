import 'package:shared_preferences/shared_preferences.dart';
import 'package:result_dart/result_dart.dart';

import '../../../shared/utils/app_error.dart';
import '../../../shared/utils/logger.dart';
import 'favorites_service.dart';

class FavoritesServiceImpl implements IFavoritesService {
  static const String _favoritesKey = 'favorites';
  final SharedPreferences _prefs;

  FavoritesServiceImpl(this._prefs);

  @override
  Future<ResultDart<bool, AppError>> saveFavoriteId({required int characterId}) async {
    try {
      final List<String> favorites = _prefs.getStringList(_favoritesKey) ?? <String>[];

      final String characterIdStr = characterId.toString();

      if (!favorites.contains(characterIdStr)) {
        favorites.add(characterIdStr);
        await _prefs.setStringList(_favoritesKey, favorites);
      }

      return const Success(true);
    } catch (e) {
      Log.error('Erro ao salvar favoritos');
      return Failure(
        AppError(
          message: 'Erro ao salvar favoritos',
          type: AppErrorType.local,
        ),
      );
    }
  }

  @override
  Future<ResultDart<bool, AppError>> deleteFavoriteId({required int characterId}) async {
    try {
      final List<String> favoriteIds = _prefs.getStringList(_favoritesKey) ?? <String>[];

      favoriteIds.remove(characterId.toString());
      await _prefs.setStringList(_favoritesKey, favoriteIds);

      return const Success(true);
    } catch (e) {
      Log.error('Erro ao deletar favoritos');
      return Failure(
        AppError(
          message: 'Erro ao deletar favoritos',
          type: AppErrorType.local,
        ),
      );
    }
  }

  @override
  Future<ResultDart<List<int>, AppError>> getFavoriteIds() async {
    try {
      final List<String> favoriteIds = _prefs.getStringList(_favoritesKey) ?? <String>[];
      final List<int> favoritesInt = favoriteIds.map((e) => int.parse(e)).toList();
      return Success(favoritesInt);
    } catch (e) {
      Log.error('Erro ao buscar favoritos');
      return Failure(
        AppError(
          message: 'Erro ao buscar favoritos',
          type: AppErrorType.local,
        ),
      );
    }
  }

  @override
  Future<ResultDart<bool, AppError>> deleteAllFavoriteIds() async {
    try {
      final isRemoved = await _prefs.remove(_favoritesKey);

      return Success(isRemoved);
    } catch (e) {
      Log.error('Erro ao deletar todos favoritos');
      return Failure(
        AppError(
          message: 'Erro ao deletar todos favoritos',
          type: AppErrorType.local,
        ),
      );
    }
  }
}
