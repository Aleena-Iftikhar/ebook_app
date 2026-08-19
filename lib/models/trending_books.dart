class TrendingBook {
  final String key;
  final String title;
  final String? authorName;
  final int? coverId;

  TrendingBook({
    required this.key,
    required this.title,
    this.authorName,
    this.coverId,
  });

  factory TrendingBook.fromJson(Map<String, dynamic> json) {
    return TrendingBook(
      key: json['key'] ?? '',
      title: json['title'] ?? 'Unknown Title',
      authorName: (json['author_name'] != null && json['author_name'].isNotEmpty)
          ? json['author_name'][0]
          : null,
      coverId: json['cover_i'],
    );
  }

  // Cover image URL
  String? get coverImageUrl {
    if (coverId == null) return null;
    return 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';
  }
}