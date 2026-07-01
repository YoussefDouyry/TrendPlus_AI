import 'package:flutter_test/flutter_test.dart';

import 'package:trendpulse_ai/features/preferences/domain/entities/user_preferences.dart';
import 'package:trendpulse_ai/features/trends/data/models/news_article_model.dart';
import 'package:trendpulse_ai/features/trends/data/models/trend_model.dart';
import 'package:trendpulse_ai/features/trends/data/repositories/mock_trend_repository.dart';

void main() {
  group('Trend model', () {
    test('shouldCreateTrendFromValidJson', () {
      final json = {
        'id': 1,
        'title': 'AI trend',
        'summary': 'AI summary',
        'countryCode': 'WORLD',
        'countryName': 'Monde',
        'category': 'TECHNOLOGY',
        'trendType': 'RISING',
        'importanceScore': 90,
        'detectedAt': '2026-06-23T10:00:00',
        'articles': [],
      };

      final trend = Trend.fromJson(json);

      expect(trend.id, 1);
      expect(trend.title, 'AI trend');
      expect(trend.category, 'TECHNOLOGY');
      expect(trend.importanceScore, 90);
    });
  });

  group('NewsArticle model', () {
    test('shouldCreateNewsArticleFromValidJson', () {
      final json = {
        'id': 1,
        'title': 'Article title',
        'description': 'Description',
        'url': 'https://example.com',
        'sourceName': 'Reuters',
        'publishedAt': '2026-06-23T10:00:00',
      };

      final article = NewsArticle.fromJson(json);

      expect(article.id, 1);
      expect(article.sourceName, 'Reuters');
      expect(article.url, 'https://example.com');
    });
  });

  group('UserPreferences model', () {
    test('shouldCreateUserPreferencesFromValidJson', () {
      final json = {
        'mainCountryCode': 'FR',
        'languageCode': 'fr',
        'preferredCategories': ['TECHNOLOGY', 'ECONOMY'],
        'notificationsEnabled': true,
        'darkModeEnabled': false,
      };

      final prefs = UserPreferences.fromJson(json);

      expect(prefs.mainCountryCode, 'FR');
      expect(prefs.preferredCategories, ['TECHNOLOGY', 'ECONOMY']);
      expect(prefs.notificationsEnabled, true);
    });

    test('shouldUseDefaultsForMissingJsonFields', () {
      final prefs = UserPreferences.fromJson({});

      expect(prefs.mainCountryCode, 'WORLD');
      expect(prefs.languageCode, 'fr');
      expect(prefs.preferredCategories, isEmpty);
    });
  });

  group('MockTrendRepository', () {
    late MockTrendRepository repository;

    setUp(() {
      repository = MockTrendRepository();
    });

    test('shouldReturnGlobalTrends', () async {
      final trends = await repository.getGlobalTrends();

      expect(trends, isNotEmpty);
      expect(trends.every((t) => t.countryCode == 'WORLD'), isTrue);
    });

    test('shouldSearchTrendsByQuery', () async {
      final trends = await repository.searchTrends('pétrole');

      expect(trends, isNotEmpty);
      expect(
        trends.any((t) => t.title.toLowerCase().contains('pétrole')),
        isTrue,
      );
    });

    test('shouldReturnTrendById', () async {
      final trend = await repository.getTrendById(1);

      expect(trend.id, 1);
      expect(trend.title, isNotEmpty);
    });
  });
}
