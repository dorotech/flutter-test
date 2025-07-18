import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter/material.dart';
import 'package:result_dart/result_dart.dart';

abstract class IThemeRepository {
  Future<ResultDart<bool, AppError>> saveThemeMode(ThemeMode mode);
  Future<ResultDart<ThemeMode, AppError>> getThemeMode();
}