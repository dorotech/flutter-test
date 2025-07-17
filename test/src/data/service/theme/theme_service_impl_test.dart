import 'package:doro_tech/src/data/service/theme/theme_service_impl.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
  });

  late ThemeServiceImpl service;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSharedPreferences = MockSharedPreferences();
    service = ThemeServiceImpl(mockSharedPreferences);
  });

  group('getThemeMode', () {
    test('should return saved ThemeMode on success', () async {
      when(() => mockSharedPreferences.getInt('theme_mode'))
          .thenReturn(ThemeMode.dark.index);

      final result = await service.getThemeMode();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), ThemeMode.dark);
      verify(() => mockSharedPreferences.getInt('theme_mode')).called(1);
    });

    test('should return system ThemeMode if no saved value', () async {
      when(() => mockSharedPreferences.getInt('theme_mode'))
          .thenReturn(null);

      final result = await service.getThemeMode();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), ThemeMode.system);
      verify(() => mockSharedPreferences.getInt('theme_mode')).called(1);
    });

    test('should return AppError on exception', () async {
      when(() => mockSharedPreferences.getInt('theme_mode'))
          .thenThrow(Exception('Error'));

      final result = await service.getThemeMode();

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
    });
  });

  group('saveThemeMode', () {
    test('should save ThemeMode on success', () async {
      when(() => mockSharedPreferences.setInt('theme_mode', any()))
          .thenAnswer((_) async => true);

      final result = await service.saveThemeMode(ThemeMode.light);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockSharedPreferences.setInt('theme_mode', ThemeMode.light.index)).called(1);
    });

    test('should return AppError on exception', () async {
      when(() => mockSharedPreferences.setInt('theme_mode', any()))
          .thenThrow(Exception('Error'));

      final result = await service.saveThemeMode(ThemeMode.light);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
    });
  });
}
