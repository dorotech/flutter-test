import 'package:flutter/material.dart';
import 'package:rick_and_morty_flutter/utils/responsivity.dart';

import '../utils/constrants.dart';

class FilterWidget extends StatefulWidget {
  final String nameFilter;
  final String statusFilter;
  final String speciesFilter;
  final String genderFilter;
  final Function(String) onNameChanged;
  final Function(String) onStatusChanged;
  final Function(String) onSpeciesChanged;
  final Function(String) onGenderChanged;
  final VoidCallback onApplyFilters;
  final VoidCallback onClearFilters;

  const FilterWidget({
    super.key,
    required this.nameFilter,
    required this.statusFilter,
    required this.speciesFilter,
    required this.genderFilter,
    required this.onNameChanged,
    required this.onStatusChanged,
    required this.onSpeciesChanged,
    required this.onGenderChanged,
    required this.onApplyFilters,
    required this.onClearFilters,
  });

  @override
  State<FilterWidget> createState() => _FilterWidgetState();
}

class _FilterWidgetState extends State<FilterWidget> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _speciesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.nameFilter;
    _speciesController.text = widget.speciesFilter;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _speciesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = Responsivity.isDesktop(context);

    return Card(
      margin: const EdgeInsets.all(AppSizes.paddingMedium),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Filtros', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSizes.paddingMedium),
            if (isDesktop) _buildDesktopFilters() else _buildMobileFilters(),
            const SizedBox(height: AppSizes.paddingMedium),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: widget.onApplyFilters,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMedium)),
                    ),
                    child: const Text('Aplicar filtros'),
                  ),
                ),
                const SizedBox(width: AppSizes.paddingMedium),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      _nameController.clear();
                      _speciesController.clear();
                      widget.onClearFilters();
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMedium)),
                    ),
                    child: const Text('Limpar'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesktopFilters() {
    return Row(
      spacing: AppSizes.paddingMedium,
      children: [
        Expanded(child: _buildNameField()),
        Expanded(child: _buildStatusDropdown()),
        Expanded(child: _buildSpeciesField()),
        Expanded(child: _buildGenderDropdown()),
      ],
    );
  }

  Widget _buildMobileFilters() {
    return Column(
      spacing: AppSizes.paddingMedium,
      children: [
        _buildNameField(),
        _buildStatusDropdown(),
        _buildSpeciesField(),
        _buildGenderDropdown(),
      ],
    );
  }

  Widget _buildNameField() {
    return TextField(
      controller: _nameController,
      decoration: InputDecoration(
        labelText: 'Nome',
        hintText: 'Buscar por nome...',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMedium)),
        prefixIcon: const Icon(Icons.search),
      ),
      onChanged: widget.onNameChanged,
    );
  }

  Widget _buildSpeciesField() {
    return TextField(
      controller: _speciesController,
      decoration: InputDecoration(
        labelText: 'Espécie',
        hintText: 'Buscar por espécie...',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMedium)),
        prefixIcon: const Icon(Icons.category),
      ),
      onChanged: widget.onSpeciesChanged,
    );
  }

  Widget _buildStatusDropdown() {
    return DropdownButtonFormField<String>(
      value: widget.statusFilter.isEmpty ? null : widget.statusFilter,
      decoration: InputDecoration(
        labelText: 'Status',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMedium)),
        prefixIcon: const Icon(Icons.favorite),
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
      items: const [
        DropdownMenuItem(value: '', child: Text('Todos')),
        DropdownMenuItem(value: 'alive', child: Text('Vivo')),
        DropdownMenuItem(value: 'dead', child: Text('Morto')),
        DropdownMenuItem(value: 'unknown', child: Text('Desconhecido')),
      ],
      onChanged: (value) => widget.onStatusChanged(value ?? ''),
      icon: SizedBox.shrink(),
    );
  }

  Widget _buildGenderDropdown() {
    return DropdownButtonFormField<String>(
      value: widget.genderFilter.isEmpty ? null : widget.genderFilter,
      decoration: InputDecoration(
        label: Text('Gênero'),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppSizes.radiusMedium)),
        prefixIcon: const Icon(Icons.person),
        suffixIcon: const Icon(Icons.arrow_drop_down),
      ),
      items: const [
        DropdownMenuItem(value: '', child: Text('Todos')),
        DropdownMenuItem(value: 'female', child: Text('Feminino')),
        DropdownMenuItem(value: 'male', child: Text('Masculino')),
        DropdownMenuItem(value: 'genderless', child: Text('Sem gênero')),
        DropdownMenuItem(value: 'unknown', child: Text('Desconhecido')),
      ],
      onChanged: (value) => widget.onGenderChanged(value ?? ''),
      icon: SizedBox.shrink(),
    );
  }
}
