import '../models/category_model.dart';
import '../models/country_model.dart';
import '../models/news_article_model.dart';
import '../models/trend_model.dart';

class MockTrendData {
  static final DateTime _now = DateTime.now();

  static List<NewsArticle> get _sampleArticles => [
        NewsArticle(
          id: 1,
          title: 'Analyse des marchés pétroliers',
          description: 'Les analystes prévoient une hausse continue.',
          url: 'https://example.com/article1',
          sourceName: 'Reuters',
          publishedAt: _now.subtract(const Duration(hours: 2)),
        ),
        NewsArticle(
          id: 2,
          title: 'Impact sur l\'économie mondiale',
          description: 'Les consommateurs ressentent déjà les effets.',
          url: 'https://example.com/article2',
          sourceName: 'Bloomberg',
          publishedAt: _now.subtract(const Duration(hours: 4)),
        ),
        NewsArticle(
          id: 3,
          title: 'Réactions des pays producteurs',
          description: 'L\'OPEP se réunit en urgence.',
          url: 'https://example.com/article3',
          sourceName: 'AFP',
          publishedAt: _now.subtract(const Duration(hours: 6)),
        ),
      ];

  static List<Trend> get trends => [
        Trend(
          id: 1,
          title: 'Hausse du prix du pétrole',
          summary:
              'Le prix du pétrole augmente après de nouvelles tensions géopolitiques en Moyen-Orient.',
          countryCode: 'WORLD',
          countryName: 'Monde',
          category: 'ECONOMY',
          trendType: 'RISING',
          importanceScore: 88,
          detectedAt: _now.subtract(const Duration(hours: 1)),
          articles: _sampleArticles,
        ),
        Trend(
          id: 2,
          title: 'Nouvelle technologie IA révolutionnaire',
          summary:
              'Une startup annonce un modèle d\'IA capable de résumer des documents en temps réel.',
          countryCode: 'US',
          countryName: 'États-Unis',
          category: 'TECHNOLOGY',
          trendType: 'RISING',
          importanceScore: 92,
          detectedAt: _now.subtract(const Duration(hours: 2)),
          articles: _sampleArticles.take(2).toList(),
        ),
        Trend(
          id: 3,
          title: 'Résultat sportif important',
          summary:
              'L\'équipe nationale remporte la finale après une performance historique.',
          countryCode: 'FR',
          countryName: 'France',
          category: 'SPORT',
          trendType: 'CRITICAL',
          importanceScore: 95,
          detectedAt: _now.subtract(const Duration(hours: 3)),
          articles: [],
        ),
        Trend(
          id: 4,
          title: 'Événement politique international',
          summary:
              'Les dirigeants mondiaux se réunissent pour discuter de la coopération climatique.',
          countryCode: 'WORLD',
          countryName: 'Monde',
          category: 'POLITICS',
          trendType: 'STABLE',
          importanceScore: 75,
          detectedAt: _now.subtract(const Duration(hours: 5)),
          articles: _sampleArticles.take(1).toList(),
        ),
        Trend(
          id: 5,
          title: 'Alerte météo importante',
          summary:
              'Des tempêtes violentes sont attendues sur plusieurs régions cette semaine.',
          countryCode: 'FR',
          countryName: 'France',
          category: 'CLIMATE',
          trendType: 'CRITICAL',
          importanceScore: 85,
          detectedAt: _now.subtract(const Duration(hours: 1)),
          articles: [],
        ),
        Trend(
          id: 6,
          title: 'Innovation en santé publique',
          summary:
              'Un nouveau vaccin montre des résultats prometteurs lors des essais cliniques.',
          countryCode: 'MA',
          countryName: 'Maroc',
          category: 'HEALTH',
          trendType: 'RISING',
          importanceScore: 80,
          detectedAt: _now.subtract(const Duration(hours: 6)),
          articles: [],
        ),
        Trend(
          id: 7,
          title: 'Succès au box-office',
          summary:
              'Le dernier blockbuster bat tous les records de fréquentation.',
          countryCode: 'US',
          countryName: 'États-Unis',
          category: 'ENTERTAINMENT',
          trendType: 'STABLE',
          importanceScore: 65,
          detectedAt: _now.subtract(const Duration(hours: 8)),
          articles: [],
        ),
        Trend(
          id: 8,
          title: 'Tensions cybernétiques',
          summary:
              'Plusieurs pays renforcent leur sécurité numérique face à de nouvelles menaces.',
          countryCode: 'DE',
          countryName: 'Allemagne',
          category: 'SECURITY',
          trendType: 'DECLINING',
          importanceScore: 70,
          detectedAt: _now.subtract(const Duration(hours: 10)),
          articles: [],
        ),
      ];

  static List<Country> get countries => const [
        Country(code: 'WORLD', name: 'Monde', flag: '🌍'),
        Country(code: 'FR', name: 'France', flag: '🇫🇷'),
        Country(code: 'MA', name: 'Maroc', flag: '🇲🇦'),
        Country(code: 'US', name: 'États-Unis', flag: '🇺🇸'),
        Country(code: 'ES', name: 'Espagne', flag: '🇪🇸'),
        Country(code: 'DE', name: 'Allemagne', flag: '🇩🇪'),
        Country(code: 'GB', name: 'Royaume-Uni', flag: '🇬🇧'),
        Country(code: 'IT', name: 'Italie', flag: '🇮🇹'),
        Country(code: 'CA', name: 'Canada', flag: '🇨🇦'),
      ];

  static List<Category> get categories => const [
        Category(code: 'WORLD', name: 'Monde', icon: '🌍'),
        Category(code: 'POLITICS', name: 'Politique', icon: '🏛️'),
        Category(code: 'ECONOMY', name: 'Économie', icon: '💰'),
        Category(code: 'TECHNOLOGY', name: 'Technologie', icon: '💻'),
        Category(code: 'SPORT', name: 'Sport', icon: '⚽'),
        Category(code: 'HEALTH', name: 'Santé', icon: '🏥'),
        Category(code: 'CLIMATE', name: 'Climat', icon: '🌡️'),
        Category(code: 'ENTERTAINMENT', name: 'Divertissement', icon: '🎬'),
        Category(code: 'SECURITY', name: 'Sécurité', icon: '🔒'),
        Category(code: 'LOCAL', name: 'Local', icon: '📍'),
      ];
}
