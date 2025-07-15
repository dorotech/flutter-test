import '../../../domain/models/character_model.dart';
import '../../../shared/pagination/paginated_response.dart';
import '../../../shared/pagination/pagination.dart';
import '../../../shared/utils/app_error.dart';
import 'package:result_dart/result_dart.dart';

abstract class ICharactersService {
  Future<ResultDart<PaginatedResponse<CharacterModel>, AppError>> getCharacters({
    required Pagination pagination,
  });
}
