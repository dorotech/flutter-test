import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../shared/utils/app_error.dart';
import '../../../shared/utils/logger.dart';
import 'theme_service.dart';

class ThemeServiceImpl implements IThemeService {
  static const _themeModeKey = 'theme_mode';
  final SharedPreferences _prefs;

  ThemeServiceImpl(this._prefs);

  @override
  Future<ResultDart<ThemeMode, AppError>> getThemeMode() async {
    try {
      final themeModeIndex = _prefs.getInt(_themeModeKey);
      if (themeModeIndex == null) {
        return const Success(ThemeMode.system);
      }
      return Success(ThemeMode.values[themeModeIndex]);
    } catch (e) {
      Log.error('Erro ao consultar tema salvo');
      return Failure(
        AppError(
          message: 'Erro ao consultar tema salvo',
          type: AppErrorType.local,
        ),
      );
    }
  }

  @override
  Future<ResultDart<bool, AppError>> saveThemeMode(ThemeMode mode) async {
    try {
      await _prefs.setInt(_themeModeKey, mode.index);
      return const Success(true);
    } catch (e) {
      Log.error('Erro ao salvar tema');
      return Failure(
        AppError(
          message: 'Erro ao salvar tema',
          type: AppErrorType.local,
        ),
      );
    }
  }
}
