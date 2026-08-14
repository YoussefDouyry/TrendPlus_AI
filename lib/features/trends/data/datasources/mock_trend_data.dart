import '../models/category_model.dart';
import '../models/country_model.dart';
import '../models/news_article_model.dart';
import '../models/trend_model.dart';

class MockTrendData {
  static final DateTime _now = DateTime.now();

  static List<NewsArticle> _articles(int baseId) => [
        NewsArticle(
          id: baseId,
          title: 'Analyse détaillée',
          description: 'Les experts commentent cette tendance.',
          url: 'https://example.com/article$baseId',
          sourceName: 'Reuters',
          publishedAt: _now.subtract(const Duration(hours: 2)),
        ),
        NewsArticle(
          id: baseId + 1,
          title: 'Impact local',
          description: 'Conséquences sur la population.',
          url: 'https://example.com/article${baseId + 1}',
          sourceName: 'AFP',
          publishedAt: _now.subtract(const Duration(hours: 5)),
        ),
      ];

  /// Toutes les tendances, indexées par pays (simule la base de données API).
  static final Map<String, List<Trend>> trendsByCountry = {
    'WORLD': [
      Trend(
        id: 100,
        title: 'Hausse du prix du pétrole',
        summary:
            'Le prix du pétrole augmente après de nouvelles tensions géopolitiques en Moyen-Orient.',
        countryCode: 'WORLD',
        countryName: 'Monde',
        category: 'ECONOMY',
        trendType: 'RISING',
        importanceScore: 88,
        detectedAt: _now.subtract(const Duration(hours: 1)),
        articles: _articles(100),
      ),
      Trend(
        id: 101,
        title: 'Sommet climatique mondial',
        summary:
            'Les dirigeants mondiaux se réunissent pour discuter de la coopération climatique.',
        countryCode: 'WORLD',
        countryName: 'Monde',
        category: 'POLITICS',
        trendType: 'STABLE',
        importanceScore: 75,
        detectedAt: _now.subtract(const Duration(hours: 5)),
        articles: _articles(102),
      ),
      Trend(
        id: 102,
        title: 'Pandémie : nouvelle souche surveillée',
        summary:
            'L\'OMS alerte sur une nouvelle souche virale détectée dans plusieurs régions.',
        countryCode: 'WORLD',
        countryName: 'Monde',
        category: 'HEALTH',
        trendType: 'RISING',
        importanceScore: 82,
        detectedAt: _now.subtract(const Duration(hours: 3)),
        articles: [],
      ),
    ],
    'FR': [
      Trend(
        id: 201,
        title: 'Victoire historique des Bleus',
        summary:
            'L\'équipe de France remporte la finale après une performance exceptionnelle au Stade de France.',
        countryCode: 'FR',
        countryName: 'France',
        category: 'SPORT',
        trendType: 'CRITICAL',
        importanceScore: 95,
        detectedAt: _now.subtract(const Duration(hours: 2)),
        articles: _articles(201),
      ),
      Trend(
        id: 202,
        title: 'Alerte canicule en Île-de-France',
        summary:
            'Météo France place 15 départements en vigilance orange avec des températures record.',
        countryCode: 'FR',
        countryName: 'France',
        category: 'CLIMATE',
        trendType: 'CRITICAL',
        importanceScore: 85,
        detectedAt: _now.subtract(const Duration(hours: 1)),
        articles: [],
      ),
      Trend(
        id: 203,
        title: 'Réforme des retraites : débat parlementaire',
        summary:
            'L\'Assemblée nationale examine la dernière version du projet de loi sur les retraites.',
        countryCode: 'FR',
        countryName: 'France',
        category: 'POLITICS',
        trendType: 'RISING',
        importanceScore: 78,
        detectedAt: _now.subtract(const Duration(hours: 4)),
        articles: _articles(203),
      ),
    ],
    'MA': [
      Trend(
        id: 301,
        title: 'Innovation en santé publique',
        summary:
            'Un nouveau centre de recherche médicale ouvre à Rabat avec un budget de 200 millions de dirhams.',
        countryCode: 'MA',
        countryName: 'Maroc',
        category: 'HEALTH',
        trendType: 'RISING',
        importanceScore: 80,
        detectedAt: _now.subtract(const Duration(hours: 3)),
        articles: _articles(301),
      ),
      Trend(
        id: 302,
        title: 'Record touristique à Marrakech',
        summary:
            'La ville ocre accueille 30 % de visiteurs en plus par rapport à l\'an dernier.',
        countryCode: 'MA',
        countryName: 'Maroc',
        category: 'ECONOMY',
        trendType: 'RISING',
        importanceScore: 72,
        detectedAt: _now.subtract(const Duration(hours: 6)),
        articles: [],
      ),
      Trend(
        id: 303,
        title: 'CAN 2025 : préparatifs au Maroc',
        summary:
            'Les infrastructures sportives sont en phase finale de rénovation pour la CAN.',
        countryCode: 'MA',
        countryName: 'Maroc',
        category: 'SPORT',
        trendType: 'STABLE',
        importanceScore: 88,
        detectedAt: _now.subtract(const Duration(hours: 8)),
        articles: _articles(303),
      ),
    ],
    'US': [
      Trend(
        id: 401,
        title: 'Révolution IA : GPT-5 annoncé',
        summary:
            'Une startup de Silicon Valley dévoile un modèle d\'IA surpassant tous les benchmarks.',
        countryCode: 'US',
        countryName: 'États-Unis',
        category: 'TECHNOLOGY',
        trendType: 'RISING',
        importanceScore: 92,
        detectedAt: _now.subtract(const Duration(hours: 1)),
        articles: _articles(401),
      ),
      Trend(
        id: 402,
        title: 'Box-office : record historique',
        summary:
            'Le dernier blockbuster Marvel bat tous les records de fréquentation aux États-Unis.',
        countryCode: 'US',
        countryName: 'États-Unis',
        category: 'ENTERTAINMENT',
        trendType: 'STABLE',
        importanceScore: 65,
        detectedAt: _now.subtract(const Duration(hours: 7)),
        articles: [],
      ),
      Trend(
        id: 403,
        title: 'Fed : décision sur les taux d\'intérêt',
        summary:
            'La Réserve fédérale américaine maintient ses taux, les marchés réagissent positivement.',
        countryCode: 'US',
        countryName: 'États-Unis',
        category: 'ECONOMY',
        trendType: 'STABLE',
        importanceScore: 84,
        detectedAt: _now.subtract(const Duration(hours: 4)),
        articles: _articles(403),
      ),
    ],
    'ES': [
      Trend(
        id: 501,
        title: 'La Liga : le Clasico approche',
        summary:
            'Real Madrid et Barcelone se préparent pour le match le plus attendu de la saison.',
        countryCode: 'ES',
        countryName: 'Espagne',
        category: 'SPORT',
        trendType: 'CRITICAL',
        importanceScore: 90,
        detectedAt: _now.subtract(const Duration(hours: 2)),
        articles: _articles(501),
      ),
      Trend(
        id: 502,
        title: 'Sécheresse en Andalousie',
        summary:
            'Les réserves d\'eau atteignent un niveau critique dans le sud de l\'Espagne.',
        countryCode: 'ES',
        countryName: 'Espagne',
        category: 'CLIMATE',
        trendType: 'RISING',
        importanceScore: 76,
        detectedAt: _now.subtract(const Duration(hours: 5)),
        articles: [],
      ),
      Trend(
        id: 503,
        title: 'Tourisme : record à Barcelone',
        summary:
            'La capitale catalane dépasse les 12 millions de visiteurs sur l\'année.',
        countryCode: 'ES',
        countryName: 'Espagne',
        category: 'ECONOMY',
        trendType: 'RISING',
        importanceScore: 70,
        detectedAt: _now.subtract(const Duration(hours: 9)),
        articles: [],
      ),
    ],
    'DE': [
      Trend(
        id: 601,
        title: 'Cybersécurité : alerte nationale',
        summary:
            'L\'Allemagne renforce sa défense numérique face à de nouvelles cyberattaques ciblées.',
        countryCode: 'DE',
        countryName: 'Allemagne',
        category: 'SECURITY',
        trendType: 'CRITICAL',
        importanceScore: 87,
        detectedAt: _now.subtract(const Duration(hours: 2)),
        articles: _articles(601),
      ),
      Trend(
        id: 602,
        title: 'Industrie automobile en transition',
        summary:
            'Volkswagen annonce 10 000 nouveaux emplois dans l\'électrique à Wolfsburg.',
        countryCode: 'DE',
        countryName: 'Allemagne',
        category: 'ECONOMY',
        trendType: 'STABLE',
        importanceScore: 74,
        detectedAt: _now.subtract(const Duration(hours: 6)),
        articles: [],
      ),
      Trend(
        id: 603,
        title: 'Bundesliga : titre en jeu',
        summary:
            'Le Bayern Munich et le Bayer Leverkusen se disputent la première place.',
        countryCode: 'DE',
        countryName: 'Allemagne',
        category: 'SPORT',
        trendType: 'RISING',
        importanceScore: 68,
        detectedAt: _now.subtract(const Duration(hours: 10)),
        articles: [],
      ),
    ],
    'GB': [
      Trend(
        id: 701,
        title: 'Budget britannique dévoilé',
        summary:
            'Le gouvernement présente son budget avec des mesures fiscales controversées.',
        countryCode: 'GB',
        countryName: 'Royaume-Uni',
        category: 'POLITICS',
        trendType: 'RISING',
        importanceScore: 83,
        detectedAt: _now.subtract(const Duration(hours: 3)),
        articles: _articles(701),
      ),
      Trend(
        id: 702,
        title: 'Premier League : course au titre',
        summary:
            'Arsenal et Manchester City se neutralisent lors d\'un match nul décisif.',
        countryCode: 'GB',
        countryName: 'Royaume-Uni',
        category: 'SPORT',
        trendType: 'STABLE',
        importanceScore: 79,
        detectedAt: _now.subtract(const Duration(hours: 5)),
        articles: [],
      ),
      Trend(
        id: 703,
        title: 'Fintech londonienne en plein essor',
        summary:
            'Les startups fintech britanniques lèvent un record de 5 milliards de livres.',
        countryCode: 'GB',
        countryName: 'Royaume-Uni',
        category: 'TECHNOLOGY',
        trendType: 'RISING',
        importanceScore: 71,
        detectedAt: _now.subtract(const Duration(hours: 8)),
        articles: [],
      ),
    ],
    'IT': [
      Trend(
        id: 801,
        title: 'Venise : nouvelles mesures anti-tourism',
        summary:
            'La municipalité limite les groupes de visiteurs pour protéger le patrimoine.',
        countryCode: 'IT',
        countryName: 'Italie',
        category: 'LOCAL',
        trendType: 'STABLE',
        importanceScore: 73,
        detectedAt: _now.subtract(const Duration(hours: 4)),
        articles: _articles(801),
      ),
      Trend(
        id: 802,
        title: 'Série A : l\'Inter Milan en tête',
        summary:
            'L\'Inter conforte sa première place après une victoire écrasante 4-0.',
        countryCode: 'IT',
        countryName: 'Italie',
        category: 'SPORT',
        trendType: 'RISING',
        importanceScore: 77,
        detectedAt: _now.subtract(const Duration(hours: 6)),
        articles: [],
      ),
      Trend(
        id: 803,
        title: 'Séisme en Sicile : vigilance',
        summary:
            'Des secousses modérées ont été ressenties près de Catane, sans victimes.',
        countryCode: 'IT',
        countryName: 'Italie',
        category: 'CLIMATE',
        trendType: 'CRITICAL',
        importanceScore: 81,
        detectedAt: _now.subtract(const Duration(hours: 2)),
        articles: [],
      ),
    ],
    'CA': [
      Trend(
        id: 901,
        title: 'Feux de forêt en Colombie-Britannique',
        summary:
            'Plus de 200 feux actifs forcé l\'évacuation de 15 000 personnes.',
        countryCode: 'CA',
        countryName: 'Canada',
        category: 'CLIMATE',
        trendType: 'CRITICAL',
        importanceScore: 91,
        detectedAt: _now.subtract(const Duration(hours: 1)),
        articles: _articles(901),
      ),
      Trend(
        id: 902,
        title: 'Immigration : nouvelles quotas',
        summary:
            'Ottawa annonce une réduction des quotas d\'immigration pour 2026.',
        countryCode: 'CA',
        countryName: 'Canada',
        category: 'POLITICS',
        trendType: 'RISING',
        importanceScore: 78,
        detectedAt: _now.subtract(const Duration(hours: 5)),
        articles: [],
      ),
      Trend(
        id: 903,
        title: 'Hub IA à Montréal',
        summary:
            'Le Québec investit 500 M\$ CAD pour devenir un leader nord-américain de l\'IA.',
        countryCode: 'CA',
        countryName: 'Canada',
        category: 'TECHNOLOGY',
        trendType: 'RISING',
        importanceScore: 75,
        detectedAt: _now.subtract(const Duration(hours: 7)),
        articles: [],
      ),
    ],
  };

  /// Toutes les tendances (flat list pour recherche et détail).
  static List<Trend> get trends =>
      trendsByCountry.values.expand((list) => list).toList();

  /// Simule GET /api/trends/country/{countryCode}
  static List<Trend> forCountry(String countryCode) {
    return List<Trend>.from(
      trendsByCountry[countryCode.toUpperCase()] ?? [],
    );
  }

  /// Simule GET /api/trends/global
  static List<Trend> get globalTrends => forCountry('WORLD');

  static String countryName(String countryCode) {
    return countries
        .firstWhere(
          (c) => c.code == countryCode,
          orElse: () => const Country(code: 'WORLD', name: 'Monde', flag: '🌍'),
        )
        .name;
  }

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
