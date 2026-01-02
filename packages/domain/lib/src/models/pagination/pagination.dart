class Pagination {
  Pagination({
    int? total,
    int? perPage,
    int? currentPage,
    int? lastPages,
    String? nextPageUrl,
    dynamic prevPageUrl,
    int? from,
    int? to,
  }) {

    _total = total;
    _perPage = perPage;
    _currentPage = currentPage;
    _lastPages = lastPages;
    _nextPageUrl = nextPageUrl;
    _prevPageUrl = prevPageUrl;
    _from = from;
    _to = to;
  }

  Pagination.fromJson(dynamic json) {
    _total = json['total'];
    _perPage = json['per_page'];
    _currentPage = json['current_page'];
    _lastPages = json['last_pages'];
    _nextPageUrl = json['next_page_url'];
    _prevPageUrl = json['prev_page_url'];
    _from = json['from'];
    _to = json['to'];
  }

  int? _total;
  int? _perPage;
  int? _currentPage;
  int? _lastPages;
  String? _nextPageUrl;
  dynamic _prevPageUrl;
  int? _from;
  int? _to;

  Pagination copyWith({
    int? total,
    int? perPage,
    int? currentPage,
    int? lastPages,
    String? nextPageUrl,
    dynamic prevPageUrl,
    int? from,
    int? to,
  }) =>
      Pagination(
        total: total ?? _total,
        perPage: perPage ?? _perPage,
        currentPage: currentPage ?? _currentPage,
        lastPages: lastPages ?? _lastPages,
        nextPageUrl: nextPageUrl ?? _nextPageUrl,
        prevPageUrl: prevPageUrl ?? _prevPageUrl,
        from: from ?? _from,
        to: to ?? _to,
      );

  int? get total => _total;

  int? get perPage => _perPage;

  int? get currentPage => _currentPage;

  int? get lastPages => _lastPages;

  String? get nextPageUrl => _nextPageUrl;

  dynamic get prevPageUrl => _prevPageUrl;

  int? get from => _from;

  int? get to => _to;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['total'] = _total;
    map['per_page'] = _perPage;
    map['current_page'] = _currentPage;
    map['last_pages'] = _lastPages;
    map['next_page_url'] = _nextPageUrl;
    map['prev_page_url'] = _prevPageUrl;
    map['from'] = _from;
    map['to'] = _to;
    return map;
  }

  bool hasMoreData() =>  _currentPage! < lastPages!;
}

