import 'package:rick_and_morty_flutter/models/character_model.dart';

abstract class CharacterServiceInterface {
  Future<CharacterResponse> getCharacters({required Map<String, dynamic> params});
}