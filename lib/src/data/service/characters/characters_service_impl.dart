import 'package:dio/dio.dart';
import 'package:doro_tech/src/domain/models/character_model.dart';
import 'package:doro_tech/src/shared/pagination/paginated_response.dart';
import 'package:doro_tech/src/shared/pagination/pagination.dart';
import 'package:doro_tech/src/shared/utils/app_error.dart';
import 'package:result_dart/src/result_dart_base.dart';

import '../../../domain/enums/gender_enum.dart';
import '../../../domain/enums/status_enum.dart';
import '../../../shared/utils/logger.dart';
import 'characters_service.dart';

class CharactersServiceImpl implements ICharactersService {
  final Dio _dio;

  CharactersServiceImpl(this._dio);

  @override
  Future<ResultDart<PaginatedResponse<CharacterModel>, AppError>>
  getCharacters({
    required Pagination pagination,
    String? name,
    GenderEnum? gender,
    StatusEnum? status,
  }) async {
    try {
      final Response response = await _dio.get(
        'https://rickandmortyapi.com/api/character',
        queryParameters: {
          'page': pagination.page,
          if (name != null && name.isNotEmpty) ...{'name': name},
          if (gender != null && gender != GenderEnum.all) ...{'gender': gender.genderLabel},
          if (status != null && status != StatusEnum.all) ...{'status': status.statusLabel},
        },
      );

      if (response.statusCode == 200) {
        final List<CharacterModel> characters =
            (response.data['results'] as List).map((character) {
              return CharacterModel.fromJson(character);
            }).toList();

        return Success(
          PaginatedResponse(
            pagination: pagination.copyWith(
              total: response.data['info']['count'],
            ),
            data: characters,
          ),
        );
      }

      Log.error(
        "Erro ao listar personagens. Server error: ${response.statusMessage}",
      );

      return Failure(
        AppError(
          message:
              "Erro ao listar personagens. Server error: ${response.statusMessage}",
          type: AppErrorType.server,
        ),
      );
    } on DioException catch (e) {
      if (e.response?.statusCode == 404 && e.response?.data['error'] == 'There is nothing here') {
        Log.error("API retorna 404 quando nenhum item é encontrado pelo filtro: ${e.message}");
        return Success(
          PaginatedResponse(
            pagination: pagination,
            data: [],
          ),
        );
      }

      Log.error("Erro de rede Dio: ${e.message}");
      return Failure(
        AppError(
          message: "Erro de rede Dio: ${e.message}",
          type: AppErrorType.network,
        ),
      );
    } catch (e) {
      Log.error("Erro inesperado: $e");
      return Failure(
        AppError(message: "Erro inesperado: $e", type: AppErrorType.local),
      );
    }
  }

  @override
  Future<ResultDart<List<CharacterModel>, AppError>> getFavoriteCharacters({
    required List<int> charactersIds,
  }) async {
    try {
      final Response response = await _dio.get(
        'https://rickandmortyapi.com/api/character/$charactersIds',
      );

      if (response.statusCode == 200) {
        final List<CharacterModel> characters = (response.data as List).map((
          character,
        ) {
          return CharacterModel.fromJson(character);
        }).toList();

        return Success(characters);
      }

      Log.error(
        "Erro ao listar personagens favoritos. Server error: ${response.statusMessage}",
      );

      return Failure(
        AppError(
          message:
              "Erro ao listar personagens favoritos. Server error: ${response.statusMessage}",
          type: AppErrorType.server,
        ),
      );
    } on DioException catch (e) {
      Log.error("Erro de rede Dio: ${e.message}");
      return Failure(
        AppError(
          message: "Erro de rede Dio: ${e.message}",
          type: AppErrorType.network,
        ),
      );
    } catch (e) {
      Log.error("Erro inesperado: $e");
      return Failure(
        AppError(message: "Erro inesperado: $e", type: AppErrorType.local),
      );
    }
  }
}
