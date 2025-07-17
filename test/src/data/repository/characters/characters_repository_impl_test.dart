import 'package:doro_tech/src/data/repository/characters/characters_repository_impl.dart';
import 'package:doro_tech/src/data/service/characters/characters_service.dart';
import 'package:doro_tech/src/domain/enums/gender_enum.dart';
import 'package:doro_tech/src/domain/enums/status_enum.dart';
import 'package:doro_tech/src/domain/models/character_model.dart';
import 'package:doro_tech/src/shared/pagination/paginated_response.dart';
import 'package:doro_tech/src/shared/pagination/pagination.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

class MockCharactersService extends Mock implements ICharactersService {}

void main() {
  late CharactersRepositoryImpl repository;
  late MockCharactersService mockCharactersService;

  setUp(() {
    mockCharactersService = MockCharactersService();
    repository = CharactersRepositoryImpl(charactersService: mockCharactersService);
  });

  group('getCharacters', () {
    final pagination = Pagination(page: 1);
    final characterModel = CharacterModel(
      id: 1,
      name: 'Rick Sanchez',
      status: StatusEnum.alive,
      species: 'Human',
      gender: GenderEnum.male,
      origin: 'Earth',
      location: 'Earth',
      image: '',
      episodesIds: [],
    );
    final PaginatedResponse<CharacterModel> paginatedResponse = PaginatedResponse(
      pagination: pagination.copyWith(total: 1),
      data: [characterModel],
    );

    test('should return a PaginatedResponse of CharacterModel on success', () async {
      when(() => mockCharactersService.getCharacters(
            pagination: pagination,
            name: any(named: 'name'),
            gender: any(named: 'gender'),
            status: any(named: 'status'),
          )).thenAnswer((_) async => Success(paginatedResponse));

      final result = await repository.getCharacters(
        pagination: pagination,
        name: 'Rick',
        gender: GenderEnum.male,
        status: StatusEnum.alive,
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), paginatedResponse);
      verify(() => mockCharactersService.getCharacters(
            pagination: pagination,
            name: 'Rick',
            gender: GenderEnum.male,
            status: StatusEnum.alive,
          )).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockCharactersService.getCharacters(
            pagination: pagination,
            name: any(named: 'name'),
            gender: any(named: 'gender'),
            status: any(named: 'status'),
          )).thenAnswer((_) async => Failure(appError));

      final result = await repository.getCharacters(
        pagination: pagination,
        name: 'Rick',
        gender: GenderEnum.male,
        status: StatusEnum.alive,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockCharactersService.getCharacters(
            pagination: pagination,
            name: 'Rick',
            gender: GenderEnum.male,
            status: StatusEnum.alive,
          )).called(1);
    });
  });

  group('getFavoriteCharacters', () {
    final charactersIds = [1, 2, 3];
    final characterModel = CharacterModel(
      id: 1,
      name: 'Rick Sanchez',
      status: StatusEnum.alive,
      species: 'Human',
      gender: GenderEnum.male,
      origin: 'Earth',
      location: 'Earth',
      image: '',
      episodesIds: [],
    );
    final List<CharacterModel> characterList = [characterModel];

    test('should return a list of CharacterModel on success', () async {
      when(() => mockCharactersService.getFavoriteCharacters(
            charactersIds: charactersIds,
          )).thenAnswer((_) async => Success(characterList));

      final result = await repository.getFavoriteCharacters(
        charactersIds: charactersIds,
      );

      expect(result.isSuccess(), true);
      expect(result.getOrNull(), characterList);
      verify(() => mockCharactersService.getFavoriteCharacters(
            charactersIds: charactersIds,
          )).called(1);
    });

    test('should return an AppError on failure', () async {
      final appError = AppError(message: 'Error', type: AppErrorType.local);
      when(() => mockCharactersService.getFavoriteCharacters(
            charactersIds: charactersIds,
          )).thenAnswer((_) async => Failure(appError));

      final result = await repository.getFavoriteCharacters(
        charactersIds: charactersIds,
      );

      expect(result.isError(), true);
      expect(result.exceptionOrNull(), appError);
      verify(() => mockCharactersService.getFavoriteCharacters(
            charactersIds: charactersIds,
          )).called(1);
    });
  });
}