import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/state/view_state.dart';
import '../../../preferences/presentation/providers/preferences_provider.dart';
import '../../../trends/data/models/trend_model.dart';
import '../../../trends/domain/repositories/trend_repository.dart';

class SearchNotifier extends StateNotifier<ViewState<List<Trend>>> {
  final TrendRepository _repository;
  Timer? _debounceTimer;
  String _lastQuery = '';

  SearchNotifier(this._repository) : super(ViewState.initial());

  void search(String query) {
    _debounceTimer?.cancel();

    if (query.trim().isEmpty) {
      _lastQuery = '';
      state = ViewState.initial();
      return;
    }

    _debounceTimer = Timer(const Duration(milliseconds: 500), () {
      _performSearch(query.trim());
    });
  }

  Future<void> _performSearch(String query) async {
    if (query == _lastQuery && state.status == ViewStatus.success) return;
    _lastQuery = query;

    state = ViewState.loading();
    try {
      final results = await _repository.searchTrends(query);
      if (results.isEmpty) {
        state = ViewState.empty();
        return;
      }
      state = ViewState.success(results);
    } catch (e) {
      state = ViewState.error(
        e.toString().replaceFirst('ApiException: ', ''),
      );
    }
  }

  void clear() {
    _debounceTimer?.cancel();
    _lastQuery = '';
    state = ViewState.initial();
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    super.dispose();
  }
}

final searchProvider =
    StateNotifierProvider<SearchNotifier, ViewState<List<Trend>>>((ref) {
  final repository = ref.watch(trendRepositoryProvider);
  return SearchNotifier(repository);
});
