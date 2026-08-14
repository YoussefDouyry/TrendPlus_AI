import '../../domain/repositories/trend_repository.dart';
import '../datasources/mock_trend_data.dart';
import '../models/category_model.dart';
import '../models/country_model.dart';
import '../models/trend_model.dart';

class MockTrendRepository implements TrendRepository {
  Future<void> _simulateDelay() =>
      Future<void>.delayed(const Duration(milliseconds: 600));

  @override
  Future<List<Trend>> getGlobalTrends() async {
    await _simulateDelay();
    return MockTrendData.globalTrends;
  }

  @override
  Future<List<Trend>> getCountryTrends(String countryCode) async {
    await _simulateDelay();
    // GET /api/trends/country/{countryCode}
    if (countryCode == 'WORLD') {
      // Aperçu régional : une tendance phare par pays
      return MockTrendData.countries
          .where((c) => c.code != 'WORLD')
          .map((c) => MockTrendData.forCountry(c.code))
          .where((list) => list.isNotEmpty)
          .map((list) => list.first)
          .toList();
    }
    return MockTrendData.forCountry(countryCode);
  }

  @override
  Future<List<Trend>> getPersonalizedTrends({
    required String countryCode,
    required List<String> categories,
  }) async {
    await _simulateDelay();
    final countryTrends = MockTrendData.forCountry(countryCode);
    if (categories.isEmpty) return countryTrends;

    return countryTrends
        .where((t) => categories.contains(t.category))
        .toList();
  }

  @override
  Future<Trend> getTrendById(int id) async {
    await _simulateDelay();
    return MockTrendData.trends.firstWhere((t) => t.id == id);
  }

  @override
  Future<List<Trend>> searchTrends(String query) async {
    await _simulateDelay();
    final lowerQuery = query.toLowerCase();
    return MockTrendData.trends
        .where(
          (t) =>
              t.title.toLowerCase().contains(lowerQuery) ||
              t.summary.toLowerCase().contains(lowerQuery) ||
              t.countryName.toLowerCase().contains(lowerQuery) ||
              t.category.toLowerCase().contains(lowerQuery),
        )
        .toList();
  }

  @override
  Future<List<Country>> getCountries() async {
    await _simulateDelay();
    return MockTrendData.countries;
  }

  @override
  Future<List<Category>> getCategories() async {
    await _simulateDelay();
    return MockTrendData.categories;
  }
}
