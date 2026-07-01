import '../../data/models/category_model.dart';
import '../../data/models/country_model.dart';
import '../../data/models/trend_model.dart';

abstract class TrendRepository {
  Future<List<Trend>> getGlobalTrends();
  Future<List<Trend>> getCountryTrends(String countryCode);
  Future<List<Trend>> getPersonalizedTrends({
    required String countryCode,
    required List<String> categories,
  });
  Future<Trend> getTrendById(int id);
  Future<List<Trend>> searchTrends(String query);
  Future<List<Country>> getCountries();
  Future<List<Category>> getCategories();
}
