import 'package:rick_and_morty_flutter/models/character_model.dart';
import 'package:rick_and_morty_flutter/repositories/character_repository.dart';
import 'package:rick_and_morty_flutter/services/character_service_interface.dart';

abstract class CharacterRepositoryInterface {
  Future<CharacterResponse> getAllCharacters({int page, String? name, String? status, String? species, String? gender});

  CharacterRepositoryInterface();

  factory CharacterRepositoryInterface.factory(CharacterServiceInterface service) => CharacterRepository(service: service);
}
