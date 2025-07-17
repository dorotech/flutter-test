import 'package:flutter/material.dart';

import '../pagination/paginated_response.dart';
import '../pagination/pagination.dart';

enum PaginationState { loading, error, success }

class ManualPaginationController<T> {
  final ValueNotifier<PaginationState> paginationState = ValueNotifier(
    PaginationState.loading,
  );

  final ScrollController scrollController = ScrollController();

  final Future<PaginatedResponse<T>?> Function({required Pagination pagination})
  fetchPage;

  final int itemsPerPage;
  final ValueNotifier<List<T>> currentPageData = ValueNotifier([]);
  PaginatedResponse<T> cachedData;
  int currentPage = 1;
  late int currentDisplayLimit;

  final List<int> availableDisplayLimits;

  ManualPaginationController({
    required this.itemsPerPage,
    required this.fetchPage,
    this.availableDisplayLimits = const [5, 10, 20],
  }) : cachedData = PaginatedResponse(
         pagination: Pagination(perPage: itemsPerPage),
         data: [],
       ) {
    currentDisplayLimit = availableDisplayLimits.last;
    getData();
  }

  Future<void> getData() async {
    try {
      paginationState.value = PaginationState.loading;
      final newPage = await fetchPage(pagination: cachedData.pagination);
      if (newPage != null) {
        cachedData.merge(newPage);
        paginationState.value = PaginationState.success;
        updateCurrentPageData();
      } else {
        paginationState.value = PaginationState.error;
      }
    } catch (e) {
      paginationState.value = PaginationState.error;
    }
  }

  void updateCurrentPageData() {
    if (_isCacheSufficient || !cachedData.pagination.hasMorePages) {
      _updateCurrentPageFromCache();
      return;
    }

    getData();
  }

  bool get _isCacheSufficient =>
      cachedData.data.length >= currentPage * currentDisplayLimit;

  void _updateCurrentPageFromCache() {
    final start = (currentPage - 1) * currentDisplayLimit;
    final end = (start + currentDisplayLimit).clamp(0, cachedData.data.length);
    currentPageData.value = cachedData.data.sublist(start, end);
  }

  int get currentPagesAmount =>
      (cachedData.pagination.total! / currentDisplayLimit).ceil();

  void onTapBack() {
    if (currentPage > 1) {
      scrollController.animateTo(0, duration: Duration(seconds: 1), curve: Curves.easeOut);
      currentPage--;
      updateCurrentPageData();
    }
  }

  void onTapForward() {
    if (currentPage < currentPagesAmount) {
      scrollController.animateTo(0, duration: Duration(seconds: 1), curve: Curves.easeOut);
      currentPage++;
      updateCurrentPageData();
    }
  }

  void onChangeItemsPerPage(int? items) {
    if (items != null) {
      final currentIndex = (currentPage - 1) * currentDisplayLimit;
      final newCurrentPage = (currentIndex ~/ items) + 1;
      currentPage = newCurrentPage;

      currentDisplayLimit = items;
      updateCurrentPageData();
    }
  }

  Future<void> reset() async {
    cachedData = PaginatedResponse(
      pagination: Pagination(perPage: itemsPerPage),
      data: [],
    );
    currentPageData.value = [];
    currentPage = 1;
    getData();
  }

  void dispose() {
    paginationState.dispose();
  }
}
