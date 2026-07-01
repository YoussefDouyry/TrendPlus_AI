class NewsArticle {
  final int id;
  final String title;
  final String description;
  final String url;
  final String sourceName;
  final DateTime publishedAt;

  const NewsArticle({
    required this.id,
    required this.title,
    required this.description,
    required this.url,
    required this.sourceName,
    required this.publishedAt,
  });

  factory NewsArticle.fromJson(Map<String, dynamic> json) {
    return NewsArticle(
      id: json['id'] as int,
      title: json['title'] as String,
      description: json['description'] as String,
      url: json['url'] as String,
      sourceName: json['sourceName'] as String,
      publishedAt: DateTime.parse(json['publishedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'url': url,
        'sourceName': sourceName,
        'publishedAt': publishedAt.toIso8601String(),
      };
}
