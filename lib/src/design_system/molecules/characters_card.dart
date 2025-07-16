import 'package:flutter/material.dart';
import '../../domain/models/character_model.dart';
import 'dialogs/warning_dialog.dart';

//TODO: Analisar como deixar construtor const sem quebrar o "isFavorite"
class CharactersCard extends StatefulWidget {
  final CharacterModel characterModel;
  final Function(bool isFavorite) onTapIcon;
  final VoidCallback onTap;
  bool isFavorite;

  CharactersCard({
    required this.characterModel,
    required this.onTapIcon,
    required this.isFavorite,
    required this.onTap,
    super.key,
  });

  @override
  State<CharactersCard> createState() => _CharactersCardState();
}

class _CharactersCardState extends State<CharactersCard> {

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
      child: Card(
        color: const Color(0xFF2C2F33),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.network(
                  widget.characterModel.image,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.characterModel.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      children: [
                        Icon(
                          Icons.circle,
                          color: widget.characterModel.status.statusColor,
                          size: 10,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${widget.characterModel.status.statusLabel} - ${widget.characterModel.species}',
                          style: const TextStyle(
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Origin:',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      widget.characterModel.origin,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Type:',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                    Text(
                      widget.characterModel.type,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Row(
                      children: [
                        Column(
                          children: [
                            const Text(
                              'Gender:',
                              style: TextStyle(
                                color: Colors.white60,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              widget.characterModel.gender.genderLabel,
                              style: const TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            if (widget.isFavorite) {
                              WarningDialog.show(
                                title: 'Remover dos favoritos',
                                content:
                                'Deseja remover ${widget.characterModel.name} dos favoritos?',
                                onConfirm: () {
                                  setState(() {
                                    widget.isFavorite = !widget.isFavorite;
                                    widget.onTapIcon(widget.isFavorite);
                                  });
                                },
                              );
                            } else {
                              setState(() {
                                widget.isFavorite = !widget.isFavorite;
                                widget.onTapIcon(widget.isFavorite);
                              });
                            }
                          },
                          child: Icon(
                            size: 35,
                            widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: widget.isFavorite ? Colors.red : null,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
