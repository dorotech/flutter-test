import 'package:doro_tech/src/data/service/characters/characters_service.dart';
import 'package:doro_tech/src/domain/models/character_model.dart';
import 'package:doro_tech/src/shared/pagination/paginated_response.dart';
import 'package:doro_tech/src/shared/pagination/pagination.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:result_dart/src/result_dart_base.dart';

import '../../../domain/enums/gender_enum.dart';
import '../../../domain/enums/status_enum.dart';
import 'characters_repository.dart';

class CharactersRepositoryImpl implements ICharactersRepository {
  final ICharactersService charactersService;

  CharactersRepositoryImpl({required this.charactersService});

  @override
  Future<ResultDart<PaginatedResponse<CharacterModel>, AppError>>
  getCharacters({
    required Pagination pagination,
    String? name,
    GenderEnum? gender,
    StatusEnum? status,
  }) {
    return charactersService.getCharacters(
      pagination: pagination,
      name: name,
      gender: gender,
      status: status,
    );
  }

  @override
  Future<ResultDart<List<CharacterModel>, AppError>> getFavoriteCharacters({
    required List<int> charactersIds,
  }) {
    return charactersService.getFavoriteCharacters(
      charactersIds: charactersIds,
    );
  }
}
