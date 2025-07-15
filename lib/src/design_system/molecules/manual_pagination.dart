import 'package:flutter/material.dart';

import '../../shared/controllers/manual_pagination_controller.dart';

class ManualPagination<T> extends StatelessWidget {
  final ManualPaginationController<T> controller;
  final Widget Function(BuildContext, T) itemBuilder;
  final List<int> availableDisplayLimits;
  final int? maxColumns;

  ManualPagination({
    super.key,
    required this.controller,
    required this.itemBuilder,
    this.availableDisplayLimits = const [5, 10, 20],
    this.maxColumns,
  }) {
    controller.currentDisplayLimit = availableDisplayLimits.last;
  }

  int get currentPagesAmount => (controller.cachedData.pagination.total! / controller.currentDisplayLimit).ceil();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PaginationState>(
      valueListenable: controller.paginationState,
      builder: (context, state, child) {
        if (state == PaginationState.loading &&
            controller.currentPageData.value.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state == PaginationState.error) {
          return const Center(child: Text("Ops! Algo deu errado."));
        }

        if (state == PaginationState.success &&
            controller.currentPageData.value.isEmpty) {
          return const Center(child: Text("Nada encontrado"));
        }

        return ValueListenableBuilder(
          valueListenable: controller.currentPageData,
          builder: (_, data, __) {
            return SingleChildScrollView(
              child: Column(
                children: [
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final maxWidth = constraints.maxWidth;
                      const double itemMinWidth = 500;

                      int columns = (maxWidth / itemMinWidth).floor();
                      if (columns < 1) columns = 1;

                      final double itemWidth =
                          maxWidth / columns - 8; // - spacing opcional

                      return Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: data.map((item) {
                          return SizedBox(
                            width: itemWidth,
                            height: 250,
                            child: itemBuilder(context, item),
                          );
                        }).toList(),
                      );
                    },
                  ),
                  _buildFooter(context),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Text('Página ${controller.currentPage} '),
          if (controller.cachedData.pagination.total != null) ...{
            Text(
              'de $currentPagesAmount',
            ),
          },
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: controller.currentPage > 1
                ? () {
                    controller.currentPage--;
                    controller.updateCurrentPageData();
                  }
                : null,
          ),
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: controller.currentPage < currentPagesAmount
                ? () {
                    controller.currentPage++;
                    controller.updateCurrentPageData();
                  }
                : null,
          ),
          const SizedBox(width: 16),
          if (availableDisplayLimits.length > 1) ...{
            DropdownButton<int>(
              value: controller.currentDisplayLimit,
              items: availableDisplayLimits
                  .map(
                    (size) => DropdownMenuItem(
                      value: size,
                      child: Text('$size por página'),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  controller.currentDisplayLimit = value;
                  controller.updateCurrentPageData();
                }
              },
            ),
          },
        ],
      ),
    );
  }
}
