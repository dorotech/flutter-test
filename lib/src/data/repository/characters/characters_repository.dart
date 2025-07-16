import '../../../domain/enums/gender_enum.dart';
import '../../../domain/enums/status_enum.dart';
import '../../../domain/models/character_model.dart';
import '../../../shared/pagination/paginated_response.dart';
import '../../../shared/pagination/pagination.dart';
import '../../../shared/utils/app_error.dart';
import 'package:result_dart/result_dart.dart';

abstract class ICharactersRepository {
  Future<ResultDart<PaginatedResponse<CharacterModel>, AppError>>
  getCharacters({
    required Pagination pagination,
    String? name,
    GenderEnum? gender,
    StatusEnum? status,
  });

  Future<ResultDart<List<CharacterModel>, AppError>> getFavoriteCharacters({
    required List<int> charactersIds,
  });
}
