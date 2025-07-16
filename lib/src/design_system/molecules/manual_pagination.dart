import 'package:flutter/material.dart';

import '../../shared/controllers/manual_pagination_controller.dart';
import 'app_dropdown.dart';

class ManualPagination<T> extends StatelessWidget {
  final ManualPaginationController<T> controller;
  final Widget Function(BuildContext, T) itemBuilder;

  const ManualPagination({
    super.key,
    required this.controller,
    required this.itemBuilder,
  });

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
                          maxWidth / columns - 8;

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
          if (controller.availableDisplayLimits.length > 1) ...{
            const Spacer(),
            AppDropdown<int>(
              label: 'Personagens por página',
              value: controller.currentDisplayLimit,
              items: controller.availableDisplayLimits,
              itemLabelBuilder: (count) => count.toString(),
              onChanged: (value) {
                if (value != null) {

                  final currentIndex = (controller.currentPage - 1) * controller.currentDisplayLimit;
                  final newCurrentPage = (currentIndex ~/ value) + 1;
                  controller.currentPage = newCurrentPage;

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
