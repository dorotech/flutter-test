import 'package:doro_tech/src/data/repository/theme/theme_repository_impl.dart';
import 'package:doro_tech/src/data/service/theme/theme_service.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockThemeService extends Mock implements IThemeService {}

void main() {
  setUpAll(() {
    registerFallbackValue(ThemeMode.system);
  });

  late ThemeRepositoryImpl repository;
  late MockThemeService mockThemeService;

  setUp(() {
    mockThemeService = MockThemeService();
    repository = ThemeRepositoryImpl(themeService: mockThemeService);
  });

  group('saveThemeMode', () {
    test('should return true on success', () async {
      when(() => mockThemeService.saveThemeMode(any()))
          .thenAnswer((_) async => const Success(true));

      final result = await repository.saveThemeMode(ThemeMode.dark);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockThemeService.saveThemeMode(ThemeMode.dark)).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockThemeService.saveThemeMode(any()))
          .thenAnswer((_) async => Failure(appError));

      final result = await repository.saveThemeMode(ThemeMode.dark);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockThemeService.saveThemeMode(ThemeMode.dark)).called(1);
    });
  });

  group('getThemeMode', () {
    test('should return ThemeMode on success', () async {
      when(() => mockThemeService.getThemeMode())
          .thenAnswer((_) async => const Success(ThemeMode.light));

      final result = await repository.getThemeMode();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), ThemeMode.light);
      verify(() => mockThemeService.getThemeMode()).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockThemeService.getThemeMode())
          .thenAnswer((_) async => Failure(appError));

      final result = await repository.getThemeMode();

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockThemeService.getThemeMode()).called(1);
    });
  });
}