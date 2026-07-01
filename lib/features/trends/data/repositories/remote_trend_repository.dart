import 'package:dio/dio.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/repositories/trend_repository.dart';
import '../datasources/mock_trend_data.dart';
import '../models/category_model.dart';
import '../models/country_model.dart';
import '../models/trend_model.dart';

class RemoteTrendRepository implements TrendRepository {
  final Dio _dio;

  RemoteTrendRepository(this._dio);

  List<Trend> _parseTrendList(dynamic data) {
    if (data is! List) {
      throw const ApiException('Format de réponse invalide');
    }
    return data
        .map((item) => Trend.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<Trend>> getGlobalTrends() async {
    try {
      final response = await _dio.get<List<dynamic>>('/api/trends/global');
      return _parseTrendList(response.data);
    } on DioException catch (e) {
      throw ApiException(
        'Impossible de charger les tendances. Vérifiez votre connexion.',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<List<Trend>> getCountryTrends(String countryCode) async {
    try {
      final response =
          await _dio.get<List<dynamic>>('/api/trends/country/$countryCode');
      return _parseTrendList(response.data);
    } on DioException catch (e) {
      throw ApiException(
        'Impossible de charger les tendances. Vérifiez votre connexion.',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<List<Trend>> getPersonalizedTrends({
    required String countryCode,
    required List<String> categories,
  }) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        '/api/trends/personalized',
        queryParameters: {
          'countryCode': countryCode,
          'categories': categories.join(','),
        },
      );
      return _parseTrendList(response.data);
    } on DioException catch (e) {
      throw ApiException(
        'Impossible de charger les tendances. Vérifiez votre connexion.',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<Trend> getTrendById(int id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/api/trends/$id');
      return Trend.fromJson(response.data!);
    } on DioException catch (e) {
      throw ApiException(
        'Une erreur est survenue. Réessayez plus tard.',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<List<Trend>> searchTrends(String query) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        '/api/trends/search',
        queryParameters: {'q': query},
      );
      return _parseTrendList(response.data);
    } on DioException catch (e) {
      throw ApiException(
        'Une erreur est survenue. Réessayez plus tard.',
        statusCode: e.response?.statusCode,
      );
    }
  }

  @override
  Future<List<Country>> getCountries() async {
    try {
      final response = await _dio.get<List<dynamic>>('/api/countries');
      final data = response.data;
      if (data is! List) return MockTrendData.countries;
      return data
          .map((item) => Country.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException {
      return MockTrendData.countries;
    }
  }

  @override
  Future<List<Category>> getCategories() async {
    try {
      final response = await _dio.get<List<dynamic>>('/api/categories');
      final data = response.data;
      if (data is! List) return MockTrendData.categories;
      return data
          .map((item) => Category.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException {
      return MockTrendData.categories;
    }
  }
}
