import 'package:shared_preferences/shared_preferences.dart';

import 'favorites_service.dart';

class FavoritesServiceImpl implements IFavoritesService {
  static const String _favoritesKey = 'favorites';
  final SharedPreferences _prefs;

  FavoritesServiceImpl(this._prefs);
}
