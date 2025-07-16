import 'package:doro_tech/src/shared/pagination/pagination.dart';

class PaginatedResponse<T> {
  Pagination pagination;
  final List<T> data;

  PaginatedResponse({required this.pagination, required this.data});

  void merge(PaginatedResponse<T> newPage) {
    pagination = newPage.pagination.copyWith(page: newPage.pagination.page + 1);
    data.addAll(newPage.data);
  }
}