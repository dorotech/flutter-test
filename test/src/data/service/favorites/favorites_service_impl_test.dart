import 'package:doro_tech/src/data/service/favorites/favorites_service_impl.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSharedPreferences extends Mock implements SharedPreferences {}

void main() {
  late FavoritesServiceImpl service;
  late MockSharedPreferences mockSharedPreferences;

  setUp(() {
    mockSharedPreferences = MockSharedPreferences();
    service = FavoritesServiceImpl(mockSharedPreferences);
  });

  group('saveFavoriteId', () {
    test('should save character ID to shared preferences', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenReturn([]);
      when(() => mockSharedPreferences.setStringList('favorites', any()))
          .thenAnswer((_) async => true);

      final result = await service.saveFavoriteId(characterId: 1);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockSharedPreferences.getStringList('favorites')).called(1);
      verify(() => mockSharedPreferences.setStringList('favorites', ['1'])).called(1);
    });

    test('should not save if character ID already exists', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenReturn(['1']);
      when(() => mockSharedPreferences.setStringList('favorites', any()))
          .thenAnswer((_) async => true);

      final result = await service.saveFavoriteId(characterId: 1);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockSharedPreferences.getStringList('favorites')).called(1);
      verifyNever(() => mockSharedPreferences.setStringList(any(), any()));
    });

    test('should return AppError on exception', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenThrow(Exception('Error'));

      final result = await service.saveFavoriteId(characterId: 1);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
    });
  });

  group('deleteFavoriteId', () {
    test('should delete character ID from shared preferences', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenReturn(['1', '2']);
      when(() => mockSharedPreferences.setStringList('favorites', any()))
          .thenAnswer((_) async => true);

      final result = await service.deleteFavoriteId(characterId: 1);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockSharedPreferences.getStringList('favorites')).called(1);
      verify(() => mockSharedPreferences.setStringList('favorites', ['2'])).called(1);
    });

    test('should return AppError on exception', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenThrow(Exception('Error'));

      final result = await service.deleteFavoriteId(characterId: 1);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
    });
  });

  group('getFavoriteIds', () {
    test('should return list of favorite IDs from shared preferences', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenReturn(['1', '2', '3']);

      final result = await service.getFavoriteIds();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), [1, 2, 3]);
      verify(() => mockSharedPreferences.getStringList('favorites')).called(1);
    });

    test('should return empty list if no favorites', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenReturn([]);

      final result = await service.getFavoriteIds();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), []);
    });

    test('should return AppError on exception', () async {
      when(() => mockSharedPreferences.getStringList('favorites'))
          .thenThrow(Exception('Error'));

      final result = await service.getFavoriteIds();

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
    });
  });

  group('deleteAllFavoriteIds', () {
    test('should delete all favorite IDs from shared preferences', () async {
      when(() => mockSharedPreferences.remove('favorites'))
          .thenAnswer((_) async => true);

      final result = await service.deleteAllFavoriteIds();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockSharedPreferences.remove('favorites')).called(1);
    });

    test('should return AppError on exception', () async {
      when(() => mockSharedPreferences.remove('favorites'))
          .thenThrow(Exception('Error'));

      final result = await service.deleteAllFavoriteIds();

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
    });
  });
}