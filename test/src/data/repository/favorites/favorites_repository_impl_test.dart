import 'package:doro_tech/src/data/repository/favorites/favorites_repository_impl.dart';
import 'package:doro_tech/src/data/service/favorites/favorites_service.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockFavoritesService extends Mock implements IFavoritesService {}

void main() {
  late FavoritesRepositoryImpl repository;
  late MockFavoritesService mockFavoritesService;

  setUp(() {
    mockFavoritesService = MockFavoritesService();
    repository = FavoritesRepositoryImpl(favoritesService: mockFavoritesService);
  });

  group('saveFavoriteId', () {
    test('should return true on success', () async {
      when(() => mockFavoritesService.saveFavoriteId(characterId: any(named: 'characterId')))
          .thenAnswer((_) async => const Success(true));

      final result = await repository.saveFavoriteId(characterId: 1);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockFavoritesService.saveFavoriteId(characterId: 1)).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockFavoritesService.saveFavoriteId(characterId: any(named: 'characterId')))
          .thenAnswer((_) async => Failure(appError));

      final result = await repository.saveFavoriteId(characterId: 1);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockFavoritesService.saveFavoriteId(characterId: 1)).called(1);
    });
  });

  group('deleteFavoriteId', () {
    test('should return true on success', () async {
      when(() => mockFavoritesService.deleteFavoriteId(characterId: any(named: 'characterId')))
          .thenAnswer((_) async => const Success(true));

      final result = await repository.deleteFavoriteId(characterId: 1);

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockFavoritesService.deleteFavoriteId(characterId: 1)).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockFavoritesService.deleteFavoriteId(characterId: any(named: 'characterId')))
          .thenAnswer((_) async => Failure(appError));

      final result = await repository.deleteFavoriteId(characterId: 1);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockFavoritesService.deleteFavoriteId(characterId: 1)).called(1);
    });
  });

  group('getFavoriteIds', () {
    test('should return a list of int on success', () async {
      when(() => mockFavoritesService.getFavoriteIds())
          .thenAnswer((_) async => const Success([1, 2, 3]));

      final result = await repository.getFavoriteIds();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), [1, 2, 3]);
      verify(() => mockFavoritesService.getFavoriteIds()).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockFavoritesService.getFavoriteIds())
          .thenAnswer((_) async => Failure(appError));

      final result = await repository.getFavoriteIds();

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockFavoritesService.getFavoriteIds()).called(1);
    });
  });

  group('deleteAllFavoriteIds', () {
    test('should return true on success', () async {
      when(() => mockFavoritesService.deleteAllFavoriteIds())
          .thenAnswer((_) async => const Success(true));

      final result = await repository.deleteAllFavoriteIds();

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), true);
      verify(() => mockFavoritesService.deleteAllFavoriteIds()).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockFavoritesService.deleteAllFavoriteIds())
          .thenAnswer((_) async => Failure(appError));

      final result = await repository.deleteAllFavoriteIds();

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockFavoritesService.deleteAllFavoriteIds()).called(1);
    });
  });
}
