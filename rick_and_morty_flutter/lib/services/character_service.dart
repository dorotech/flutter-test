import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:rick_and_morty_flutter/main.dart';
import 'package:rick_and_morty_flutter/models/character_model.dart';
import 'package:rick_and_morty_flutter/services/character_service_interface.dart';

class CharacterService extends CharacterServiceInterface {
  final String endpoint = 'character/';

  CharacterService();

  @override
  Future<CharacterResponse> getCharacters({required Map<String, dynamic> params}) async {
    try {
      Uri uri = Uri.parse('$baseUrl$endpoint').replace(queryParameters: params);
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        return CharacterResponse.fromJson(jsonData);
      } else if (response.statusCode == 404) {
        return CharacterResponse(
          info: CharacterInfo(count: 0, pages: 0),
          results: [],
        );
      } else {
        throw Exception('Erro ao carregar os personagens.\nTente novamente trocando os filtros');
      }
    } catch (e) {
      rethrow;
    }
  }
}