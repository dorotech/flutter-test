import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

import '../../../shared/utils/app_error.dart';
import 'theme_repository.dart';
import '../../service/theme/theme_service.dart';

class ThemeRepositoryImpl implements IThemeRepository {
  final IThemeService themeService;

  ThemeRepositoryImpl({required this.themeService});

  @override
  Future<ResultDart<ThemeMode, AppError>> getThemeMode() {
    return themeService.getThemeMode();
  }

  @override
  Future<ResultDart<bool, AppError>> saveThemeMode(ThemeMode mode) {
    return themeService.saveThemeMode(mode);
  }
}