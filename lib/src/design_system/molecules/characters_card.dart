import 'package:flutter/material.dart';
import '../../domain/models/character_model.dart';
import 'dialogs/warning_dialog.dart';

class CharactersCard extends StatefulWidget {
  final CharacterModel characterModel;
  final Function(bool isFavorite) onTapFavoriteIcon;
  final VoidCallback onTapCard;
  final bool isFavorite;

  const CharactersCard({
    required this.characterModel,
    required this.onTapFavoriteIcon,
    required this.isFavorite,
    required this.onTapCard,
    super.key,
  });

  @override
  State<CharactersCard> createState() => _CharactersCardState();
}

class _CharactersCardState extends State<CharactersCard> {
  late bool isFavorite;

  @override
  void initState() {
    isFavorite = widget.isFavorite;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTapCard,
      child: Card(
        color: Theme.of(context).colorScheme.secondary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'character_image_${widget.characterModel.id}',
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.characterModel.image,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.characterModel.name,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSecondary,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 5),
                          child: Icon(
                            Icons.circle,
                            color: widget.characterModel.status.statusColor,
                            size: 10,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '${widget.characterModel.status.statusLabel} - ${widget.characterModel.species}',
                            style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              GestureDetector(
                onTap: () {
                  if (isFavorite) {
                    WarningDialog.show(
                      title: 'Remover dos favoritos',
                      content:
                          'Deseja remover ${widget.characterModel.name} dos favoritos?',
                      onConfirm: () {
                        setState(() {
                          isFavorite = !isFavorite;
                          widget.onTapFavoriteIcon(isFavorite);
                        });
                      },
                    );
                  } else {
                    setState(() {
                      isFavorite = !isFavorite;
                      widget.onTapFavoriteIcon(isFavorite);
                    });
                  }
                },
                child: Icon(
                  size: 35,
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Theme.of(context).colorScheme.error : null,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
