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
          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Center(
                    child: Text("Ops! Algo deu errado."),
                  ),
                ),
              );
            },
          );
        }

        if (state == PaginationState.success &&
            controller.currentPageData.value.isEmpty) {
          return LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: Center(
                    child: Text("Nada encontrado"),
                  ),
                ),
              );
            },
          );
        }

        return ValueListenableBuilder(
          valueListenable: controller.currentPageData,
          builder: (_, data, __) {
            return Column(
              children: [
                Expanded(
                  child: ScrollConfiguration(
                    behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
                    child: SingleChildScrollView(
                      controller: controller.scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: data.map((item) {
                          return SizedBox(
                            width: 400,
                            height: 150,
                            child: itemBuilder(context, item),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
                _buildFooter(context),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.secondary,
      margin: EdgeInsets.only(top: 16),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Pág. ${controller.currentPage} '),
              if (controller.cachedData.pagination.total != null)
                Text('de ${controller.currentPagesAmount}'),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: controller.onTapBack
              ),
              IconButton(
                icon: const Icon(Icons.arrow_forward),
                onPressed:controller.onTapForward,
              ),
            ],
          ),
          if (controller.availableDisplayLimits.length > 1)
            Row(
              children: [
                Text('Itens/pág. '),
                AppDropdown<int>(
                  value: controller.currentDisplayLimit,
                  items: controller.availableDisplayLimits,
                  itemLabelBuilder: (count) => count.toString(),
                  onChanged: controller.onChangeItemsPerPage,
                ),
              ],
            ),
        ],
      ),
    );
  }
}
