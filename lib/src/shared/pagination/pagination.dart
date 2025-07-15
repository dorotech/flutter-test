class Pagination {
  final int page;
  final int offset;
  final int perPage;
  final int itemsCount;
  final int? total;

  Pagination({
    this.page = 0,
    this.offset = 0,
    this.perPage = 10,
    this.itemsCount = 0,
    this.total,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return Pagination(
      page: json['page'] ?? 0,
      offset: json['offset'] ?? 0,
      perPage: json['per_page'] ?? 10,
      itemsCount: json['items_count'] ?? 0,
      total: json['total'],
    );
  }

  bool get hasMorePages {
    if(total != null){
      return (page <= ((total! / perPage).ceil()));
    }
    return itemsCount == perPage;
  }


  Pagination copyWith({
    int? page,
    int? offset,
    int? perPage,
    int? itemsCount,
    int? total,
  }) {
    return Pagination(
      page: page ?? this.page,
      offset: offset ?? this.offset,
      perPage: perPage ?? this.perPage,
      itemsCount: itemsCount ?? this.itemsCount,
      total: total ?? this.total,
    );
  }
}