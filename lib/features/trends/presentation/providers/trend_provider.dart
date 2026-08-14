import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/state/view_state.dart';
import '../../../preferences/presentation/providers/preferences_provider.dart';
import '../../data/models/trend_model.dart';
import '../../domain/repositories/trend_repository.dart';

class HomeData {
  final List<Trend> globalTrends;
  final List<Trend> countryTrends;
  final List<Trend> quickTrends;
  final List<Trend> importantNews;
  final String countryCode;
  final String countryName;

  const HomeData({
    required this.globalTrends,
    required this.countryTrends,
    required this.quickTrends,
    required this.importantNews,
    required this.countryCode,
    required this.countryName,
  });
}

class HomeNotifier extends StateNotifier<ViewState<HomeData>> {
  final TrendRepository _repository;
  final String _countryCode;
  final List<String> _categories;

  HomeNotifier(this._repository, this._countryCode, this._categories)
      : super(ViewState.initial()) {
    load();
  }

  Future<void> load() async {
    state = ViewState.loading();
    try {
      final results = await Future.wait([
        _repository.getGlobalTrends(),
        _repository.getCountryTrends(_countryCode),
        _repository.getPersonalizedTrends(
          countryCode: _countryCode,
          categories: _categories,
        ),
      ]);

      final global = results[0];
      final country = results[1];
      final personalized = results[2];

      final quick = personalized
          .where((t) => t.importanceScore >= 70)
          .take(5)
          .toList();
      final important = [...global, ...country]
          .where((t) => t.importanceScore >= 80)
          .toList()
        ..sort((a, b) => b.importanceScore.compareTo(a.importanceScore));

      if (global.isEmpty && country.isEmpty) {
        state = ViewState.empty();
        return;
      }

      state = ViewState.success(
        HomeData(
          globalTrends: global,
          countryTrends: country,
          quickTrends: quick,
          importantNews: important.take(5).toList(),
          countryCode: _countryCode,
          countryName: country.isNotEmpty
              ? country.first.countryName
              : _countryCode,
        ),
      );
    } catch (e) {
      state = ViewState.error(
        e.toString().replaceFirst('ApiException: ', ''),
      );
    }
  }

  Future<void> refresh() => load();
}

final homeProvider =
    StateNotifierProvider<HomeNotifier, ViewState<HomeData>>((ref) {
  final prefs = ref.watch(preferencesProvider);
  final repository = ref.watch(trendRepositoryProvider);
  return HomeNotifier(
    repository,
    prefs.mainCountryCode,
    prefs.preferredCategories,
  );
});

class ExploreFilters {
  final String? countryCode;
  final String? category;
  final String period;
  final int minScore;
  final String? trendType;

  const ExploreFilters({
    this.countryCode,
    this.category,
    this.period = '24h',
    this.minScore = 0,
    this.trendType,
  });

  ExploreFilters copyWith({
    String? countryCode,
    String? category,
    String? period,
    int? minScore,
    String? trendType,
    bool clearCountry = false,
    bool clearCategory = false,
    bool clearTrendType = false,
  }) {
    return ExploreFilters(
      countryCode: clearCountry ? null : (countryCode ?? this.countryCode),
      category: clearCategory ? null : (category ?? this.category),
      period: period ?? this.period,
      minScore: minScore ?? this.minScore,
      trendType: clearTrendType ? null : (trendType ?? this.trendType),
    );
  }
}

class ExploreNotifier extends StateNotifier<ViewState<List<Trend>>> {
  final TrendRepository _repository;
  final String _userCountryCode;
  ExploreFilters _filters;

  ExploreNotifier(this._repository, this._filters, this._userCountryCode)
      : super(ViewState.initial()) {
    load();
  }

  ExploreFilters get filters => _filters;

  Future<void> load() async {
    state = ViewState.loading();
    try {
      List<Trend> trends;
      if (_filters.countryCode != null) {
        trends = await _repository.getCountryTrends(_filters.countryCode!);
      } else {
        trends = await _repository.getGlobalTrends();
        if (_userCountryCode != 'WORLD') {
          final countryTrends =
              await _repository.getCountryTrends(_userCountryCode);
          trends = [...trends, ...countryTrends];
        }
      }

      trends = _applyFilters(trends);

      if (trends.isEmpty) {
        state = ViewState.empty();
        return;
      }

      state = ViewState.success(trends);
    } catch (e) {
      state = ViewState.error(
        e.toString().replaceFirst('ApiException: ', ''),
      );
    }
  }

  List<Trend> _applyFilters(List<Trend> trends) {
    var filtered = trends;

    if (_filters.category != null) {
      filtered =
          filtered.where((t) => t.category == _filters.category).toList();
    }

    if (_filters.trendType != null) {
      filtered =
          filtered.where((t) => t.trendType == _filters.trendType).toList();
    }

    filtered = filtered
        .where((t) => t.importanceScore >= _filters.minScore)
        .toList();

    final now = DateTime.now();
    filtered = filtered.where((t) {
      final diff = now.difference(t.detectedAt);
      switch (_filters.period) {
        case '1h':
          return diff.inHours <= 1;
        case '24h':
          return diff.inHours <= 24;
        case '7d':
          return diff.inDays <= 7;
        case '30d':
          return diff.inDays <= 30;
        default:
          return true;
      }
    }).toList();

    filtered.sort((a, b) => b.importanceScore.compareTo(a.importanceScore));
    return filtered;
  }

  void updateFilters(ExploreFilters filters) {
    _filters = filters;
    load();
  }

  Future<void> refresh() => load();
}

final exploreFiltersProvider = StateProvider<ExploreFilters>(
  (ref) => const ExploreFilters(),
);

final exploreProvider =
    StateNotifierProvider<ExploreNotifier, ViewState<List<Trend>>>((ref) {
  final repository = ref.watch(trendRepositoryProvider);
  final filters = ref.watch(exploreFiltersProvider);
  final userCountry = ref.watch(preferencesProvider).mainCountryCode;
  return ExploreNotifier(repository, filters, userCountry);
});

class TrendDetailNotifier extends StateNotifier<ViewState<Trend>> {
  final TrendRepository _repository;
  final int _trendId;

  TrendDetailNotifier(this._repository, this._trendId)
      : super(ViewState.initial()) {
    load();
  }

  Future<void> load() async {
    state = ViewState.loading();
    try {
      final trend = await _repository.getTrendById(_trendId);
      state = ViewState.success(trend);
    } catch (e) {
      state = ViewState.error(
        e.toString().replaceFirst('ApiException: ', ''),
      );
    }
  }
}

final trendDetailProvider = StateNotifierProvider.family<
    TrendDetailNotifier, ViewState<Trend>, int>((ref, id) {
  final repository = ref.watch(trendRepositoryProvider);
  return TrendDetailNotifier(repository, id);
});
