import 'package:doro_tech/src/data/service/characters/characters_service.dart';

import 'characters_repository.dart';

class CharactersRepositoryImpl implements ICharactersRepository {
  final ICharactersService charactersService;

  CharactersRepositoryImpl({required this.charactersService});
}
