import 'news_article_model.dart';

class Trend {
  final int id;
  final String title;
  final String summary;
  final String countryCode;
  final String countryName;
  final String category;
  final String trendType;
  final int importanceScore;
  final DateTime detectedAt;
  final List<NewsArticle> articles;

  const Trend({
    required this.id,
    required this.title,
    required this.summary,
    required this.countryCode,
    required this.countryName,
    required this.category,
    required this.trendType,
    required this.importanceScore,
    required this.detectedAt,
    this.articles = const [],
  });

  factory Trend.fromJson(Map<String, dynamic> json) {
    return Trend(
      id: json['id'] as int,
      title: json['title'] as String,
      summary: json['summary'] as String,
      countryCode: json['countryCode'] as String,
      countryName: json['countryName'] as String,
      category: json['category'] as String,
      trendType: json['trendType'] as String,
      importanceScore: json['importanceScore'] as int,
      detectedAt: DateTime.parse(json['detectedAt'] as String),
      articles: json['articles'] != null
          ? List<NewsArticle>.from(
              (json['articles'] as List).map(
                (item) => NewsArticle.fromJson(item as Map<String, dynamic>),
              ),
            )
          : [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'summary': summary,
        'countryCode': countryCode,
        'countryName': countryName,
        'category': category,
        'trendType': trendType,
        'importanceScore': importanceScore,
        'detectedAt': detectedAt.toIso8601String(),
        'articles': articles.map((a) => a.toJson()).toList(),
      };
}
