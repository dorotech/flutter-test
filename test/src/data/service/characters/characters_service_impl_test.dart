import 'package:dio/dio.dart';
import 'package:doro_tech/src/data/service/characters/characters_service_impl.dart';
import 'package:doro_tech/src/domain/enums/gender_enum.dart';
import 'package:doro_tech/src/domain/enums/status_enum.dart';
import 'package:doro_tech/src/domain/models/character_model.dart';
import 'package:doro_tech/src/shared/pagination/paginated_response.dart';
import 'package:doro_tech/src/shared/pagination/pagination.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late CharactersServiceImpl service;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    service = CharactersServiceImpl(mockDio);
  });

  group('getCharacters', () {
    final pagination = Pagination(page: 1);
    final characterJson = {
      "id": 1,
      "name": "Rick Sanchez",
      "status": "Alive",
      "species": "Human",
      "type": "",
      "gender": "Male",
      "origin": {"name": "Earth", "url": ""},
      "location": {"name": "Earth", "url": ""},
      "image": "",
      "episode": [],
      "url": "",
      "created": ""
    };
    final characterModel = CharacterModel.fromJson(characterJson);
    final successResponseData = {
      "info": {"count": 1, "pages": 1, "next": null, "prev": null},
      "results": [characterJson]
    };

    test('should return a PaginatedResponse of CharacterModel on success', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: successResponseData,
            statusCode: 200,
          ));

      final result = await service.getCharacters(
        pagination: pagination,
        name: 'Rick',
        gender: GenderEnum.male,
        status: StatusEnum.alive,
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), isA<PaginatedResponse<CharacterModel>>());
      expect(result.getOrNull()!.data.first.id, characterModel.id);
      verify(() => mockDio.get(
            'https://rickandmortyapi.com/api/character',
            queryParameters: {
              'page': 1,
              'name': 'Rick',
              'gender': 'Male',
              'status': 'Alive',
            },
          )).called(1);
    });

    test('should return an empty PaginatedResponse when 404 and "There is nothing here"', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenThrow(DioException(
            requestOptions: RequestOptions(path: ''),
            response: Response(
              requestOptions: RequestOptions(path: ''),
              data: {'error': 'There is nothing here'},
              statusCode: 404,
            ),
            type: DioExceptionType.badResponse,
          ));

      final result = await service.getCharacters(
        pagination: pagination,
        name: 'NonExistent',
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), isA<PaginatedResponse<CharacterModel>>());
      expect(result.getOrNull()!.data, isEmpty);
    });

    test('should return an AppError on server error (non-200 status)', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 500,
            statusMessage: 'Internal Server Error',
          ));

      final result = await service.getCharacters(pagination: pagination);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.server);
    });

    test('should return an AppError on DioException (network error)', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenThrow(DioException(
            requestOptions: RequestOptions(path: ''),
            type: DioExceptionType.connectionError,
            error: 'Network Error',
          ));

      final result = await service.getCharacters(pagination: pagination);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.network);
    });

    test('should return an AppError on unexpected error', () async {
      when(() => mockDio.get(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenThrow(Exception('Unexpected error'));

      final result = await service.getCharacters(pagination: pagination);

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.local);
    });
  });

  group('getFavoriteCharacters', () {
    final charactersIds = [1, 2];
    final characterJson1 = {
      "id": 1,
      "name": "Rick Sanchez",
      "status": "Alive",
      "species": "Human",
      "type": "",
      "gender": "Male",
      "origin": {"name": "Earth", "url": ""},
      "location": {"name": "Earth", "url": ""},
      "image": "",
      "episode": [],
      "url": "",
      "created": ""
    };
    final characterJson2 = {
      "id": 2,
      "name": "Morty Smith",
      "status": "Alive",
      "species": "Human",
      "type": "",
      "gender": "Male",
      "origin": {"name": "Earth", "url": ""},
      "location": {"name": "Earth", "url": ""},
      "image": "",
      "episode": [],
      "url": "",
      "created": ""
    };
    final characterModel1 = CharacterModel.fromJson(characterJson1);
    final characterModel2 = CharacterModel.fromJson(characterJson2);
    final successResponseData = [characterJson1, characterJson2];

    test('should return a list of CharacterModel on success', () async {
      when(() => mockDio.get(
            any(),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: ''),
            data: successResponseData,
            statusCode: 200,
          ));

      final result = await service.getFavoriteCharacters(
        charactersIds: charactersIds,
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), isA<List<CharacterModel>>());
      expect(result.getOrNull()!.length, 2);
      expect(result.getOrNull()![0].id, characterModel1.id);
      expect(result.getOrNull()![1].id, characterModel2.id);
      verify(() => mockDio.get(
            'https://rickandmortyapi.com/api/character/[1, 2]',
          )).called(1);
    });

    test('should return an AppError on server error (non-200 status)', () async {
      when(() => mockDio.get(
            any(),
          )).thenAnswer((_) async => Response(
            requestOptions: RequestOptions(path: ''),
            statusCode: 500,
            statusMessage: 'Internal Server Error',
          ));

      final result = await service.getFavoriteCharacters(
        charactersIds: charactersIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.server);
    });

    test('should return an AppError on DioException (network error)', () async {
      when(() => mockDio.get(
            any(),
          )).thenThrow(DioException(
            requestOptions: RequestOptions(path: ''),
            type: DioExceptionType.connectionError,
            error: 'Network Error',
          ));

      final result = await service.getFavoriteCharacters(
        charactersIds: charactersIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.network);
    });

    test('should return an AppError on unexpected error', () async {
      when(() => mockDio.get(
            any(),
          )).thenThrow(Exception('Unexpected error'));

      final result = await service.getFavoriteCharacters(
        charactersIds: charactersIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), isA<AppError>());
      expect(result.exceptionOrNull()!.type, AppErrorType.local);
    });
  });
}