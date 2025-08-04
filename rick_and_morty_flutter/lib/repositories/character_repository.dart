import 'package:rick_and_morty_flutter/repositories/repository_interface.dart';
import 'package:rick_and_morty_flutter/services/character_service_interface.dart';
import '../models/character_model.dart';

class CharacterRepository extends CharacterRepositoryInterface {
  CharacterServiceInterface service;

  CharacterRepository({required this.service});

  @override
  Future<CharacterResponse> getAllCharacters({
    int page = 1,
    String? name,
    String? status,
    String? species,
    String? gender,
  }) async {
    final Map<String, String> params = {
      'page': page.toString(),
    };

    if (name != null && name.isNotEmpty) {
      params['name'] = name;
    }
    if (status != null && status.isNotEmpty) {
      params['status'] = status;
    }
    if (species != null && species.isNotEmpty) {
      params['species'] = species;
    }
    if (gender != null && gender.isNotEmpty) {
      params['gender'] = gender;
    }

    try {
      return await service.getCharacters(params: params);
    } catch(e) {
      rethrow;
    }
  }
}