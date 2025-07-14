import 'package:dio/dio.dart';

import 'characters_service.dart';

class CharactersServiceImpl implements ICharactersService {
  final Dio _dio;

  CharactersServiceImpl(this._dio);
}
