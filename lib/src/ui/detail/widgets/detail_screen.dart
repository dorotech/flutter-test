import 'package:doro_tech/src/domain/models/episode_model.dart';
import 'package:flutter/material.dart';
import 'package:doro_tech/src/domain/models/character_model.dart';
import 'package:doro_tech/src/shared/utils/app_state.dart';

import '../../../domain/enums/status_enum.dart';
import '../viewmodel/detail_viewmodel.dart';

class DetailScreen extends StatefulWidget {
  final DetailViewModel detailViewModel;
  final CharacterModel character;

  const DetailScreen({
    required this.detailViewModel,
    required this.character,
    super.key,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    widget.detailViewModel.getEpisodes(
      episodesIds: widget.character.episodesIds,
    );
    super.initState();
  }

  @override
  void dispose() {
    widget.detailViewModel.episodesState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes do Personagem')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Hero(
              tag: 'character_image_${widget.character.id}',
              child: CircleAvatar(
                radius: 80,
                backgroundImage: NetworkImage(widget.character.image),
              ),
            ),

            const SizedBox(height: 16),

            Text(widget.character.name),

            const SizedBox(height: 8),

            _buildStatusBadge(widget.character.status),

            const SizedBox(height: 24),

            _buildDetailCard([
              _buildDetailRow(
                Icons.category,
                'Espécie',
                widget.character.species,
              ),
              _buildDetailRow(
                Icons.transgender,
                'Gênero',
                widget.character.gender.genderLabel,
              ),
              _buildDetailRow(Icons.public, 'Origem', widget.character.origin),
              _buildDetailRow(
                Icons.location_on,
                'Localização',
                widget.character.location,
              ),
            ]),

            const SizedBox(height: 24),

            _buildEpisodesSection(
              episodesState: widget.detailViewModel.episodesState,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(StatusEnum status) {
    return Chip(
      label: Text(status.statusLabel),
      backgroundColor: status.statusColor,
    );
  }

  Widget _buildDetailCard(List<Widget> rows) {
    return Card(
      color: Theme.of(context).colorScheme.secondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: rows),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Theme.of(context).colorScheme.onSecondary),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                  TextSpan(
                    text: value,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEpisodesSection({
    required ValueNotifier<AppState<List<EpisodeModel>>> episodesState,
  }) {
    return ValueListenableBuilder<AppState<List<EpisodeModel>>>(
      valueListenable: episodesState,
      builder: (context, state, _) {
        if (state is LoadingState) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        if (state is ErrorState) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: const Center(
              child: Text(
                "Ops! Parece que algo não saiu como o esperado.",
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        if (state is SuccessState && state.data.isEmpty) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.5,
            child: const Center(
              child: Text(
                "Nenhuma informação sobre episódios encontrada",
                textAlign: TextAlign.center,
              ),
            ),
          );
        }

        final List<EpisodeModel> episodes = state.data!;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Episódios em que apareceu',
              style: TextStyle(color: Theme.of(context).colorScheme.onSurface),
            ),
            const SizedBox(height: 12),
            Card(
              color: Theme.of(context).colorScheme.secondary,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: episodes.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(
                      '${episodes[index].episode} - ${episodes[index].name}',
                      style: TextStyle(color: Theme.of(context).colorScheme.onSecondary),
                    ),
                    leading: Icon(
                      Icons.tv,
                      color: Theme.of(context).colorScheme.onSecondary,
                    ),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
