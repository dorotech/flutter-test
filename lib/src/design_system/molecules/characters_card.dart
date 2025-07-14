import 'package:flutter/material.dart';

import '../../domain/models/character_model.dart';

class CharactersCard extends StatefulWidget {
  final CharacterModel characterModel;

  const CharactersCard({required this.characterModel, super.key});

  @override
  State<CharactersCard> createState() => _CharactersCardState();
}

class _CharactersCardState extends State<CharactersCard> {
  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
