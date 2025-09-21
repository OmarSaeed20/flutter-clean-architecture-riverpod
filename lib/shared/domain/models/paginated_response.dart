const int PER_PAGE_LIMIT = 20;

class PaginatedResponse<T> {
  final int total;

  final int skip;

  final int limit;

  final List<T> data;

  const PaginatedResponse({
    required this.total,
    required this.skip,
    required this.data,
    this.limit = PER_PAGE_LIMIT,
  });

  factory PaginatedResponse.fromJson(
    dynamic json,
    List<T> data, {
    Function(dynamic json)? fixture,
  }) =>
      PaginatedResponse(
        total: json['total'] ?? 0,
        skip: json['skip'] ?? 0,
        data: fixture != null ? fixture(json) : data,
      );
  @override
  String toString() {
    return 'PaginatedResponse(total:$total, skip:$skip, data:${data.length})';
  }
}
