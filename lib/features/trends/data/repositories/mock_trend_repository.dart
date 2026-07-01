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
    return MockTrendData.trends
        .where((t) => t.countryCode == 'WORLD')
        .toList();
  }

  @override
  Future<List<Trend>> getCountryTrends(String countryCode) async {
    await _simulateDelay();
    return MockTrendData.trends
        .where((t) => t.countryCode == countryCode)
        .toList();
  }

  @override
  Future<List<Trend>> getPersonalizedTrends({
    required String countryCode,
    required List<String> categories,
  }) async {
    await _simulateDelay();
    return MockTrendData.trends
        .where(
          (t) =>
              categories.contains(t.category) ||
              t.countryCode == countryCode,
        )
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
