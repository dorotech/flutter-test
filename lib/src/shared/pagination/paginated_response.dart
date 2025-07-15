import 'package:doro_tech/src/shared/pagination/pagination.dart';

class PaginatedResponse<T> {
  Pagination pagination;
  final List<T> data;

  PaginatedResponse({required this.pagination, required this.data});

  factory PaginatedResponse.fromJson({
    required Map<String, dynamic> json,
    required  T Function(Map<String, dynamic>) fromJson,
  }) {
    return PaginatedResponse(
      pagination: Pagination.fromJson(json['pagination'] ?? {}),
      data: (json['data'] as List?)?.map((e) => fromJson(e)).toList() ?? [],
    );
  }

  void merge(PaginatedResponse<T> newPage) {
    pagination = newPage.pagination.copyWith(page: newPage.pagination.page + 1);
    data.addAll(newPage.data);
  }
}