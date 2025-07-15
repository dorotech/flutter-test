import 'package:flutter/material.dart';

import '../pagination/paginated_response.dart';
import '../pagination/pagination.dart';

enum PaginationState { loading, error, success }

class ManualPaginationController<T> {
  final ValueNotifier<PaginationState> paginationState = ValueNotifier(
    PaginationState.loading,
  );
  final Future<PaginatedResponse<T>?> Function({required Pagination pagination})fetchPage;
  final int itemsPerPage;
  final ValueNotifier<List<T>> currentPageData = ValueNotifier([]);
  PaginatedResponse<T> cachedData;
  int currentPage = 1;
  late int currentDisplayLimit;

  ManualPaginationController({
    required this.itemsPerPage,
    required this.fetchPage,
  }) : cachedData = PaginatedResponse(
         pagination: Pagination(perPage: itemsPerPage),
         data: [],
       ) {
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
    if (_isCacheSufficient) {
      _updateCurrentPageFromCache();
      return;
    }

    if (cachedData.pagination.hasMorePages) {
      getData();
    }
  }

  bool get _isCacheSufficient => cachedData.data.length > currentPage * currentDisplayLimit;


  void _updateCurrentPageFromCache() {
      final start = (currentPage - 1) * currentDisplayLimit;
      final end = (start + currentDisplayLimit).clamp(
        0,
        cachedData.data.length,
      );
      currentPageData.value = cachedData.data.sublist(start, end);
  }

  Future<void> reset() async {
    cachedData = PaginatedResponse(
      pagination: Pagination(perPage: itemsPerPage),
      data: [],
    );
    paginationState.value = PaginationState.loading;
    getData();
  }

  void dispose() {
    paginationState.dispose();
  }
}