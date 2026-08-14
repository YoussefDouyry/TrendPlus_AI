import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/storage/local_storage_service.dart';
import '../../domain/entities/user_preferences.dart';
import '../../../trends/data/repositories/mock_trend_repository.dart';
import '../../../trends/data/repositories/remote_trend_repository.dart';
import '../../../trends/domain/repositories/trend_repository.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

final localStorageProvider = Provider<LocalStorageService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider).value;
  if (prefs == null) {
    throw StateError('SharedPreferences not initialized');
  }
  return LocalStorageService(prefs);
});

final dioProvider = Provider((ref) => DioClient.create());

final trendRepositoryProvider = Provider<TrendRepository>((ref) {
  if (AppConfig.useMockData) {
    return MockTrendRepository();
  }
  return RemoteTrendRepository(ref.watch(dioProvider));
});

final preferencesProvider =
    StateNotifierProvider<PreferencesNotifier, UserPreferences>((ref) {
  return PreferencesNotifier(ref);
});

class PreferencesNotifier extends StateNotifier<UserPreferences> {
  final Ref _ref;
  bool _initialized = false;

  PreferencesNotifier(this._ref) : super(UserPreferences.defaults()) {
    _load();
  }

  Future<void> _load() async {
    final prefsAsync = _ref.read(sharedPreferencesProvider);
    await prefsAsync.when(
      data: (sharedPrefs) {
        final storage = LocalStorageService(sharedPrefs);
        state = storage.getUserPreferences();
        _initialized = true;
      },
      loading: () {},
      error: (e, st) {},
    );
  }

  Future<void> ensureLoaded() async {
    if (_initialized) return;
    await _load();
  }

  Future<void> updatePreferences(UserPreferences preferences) async {
    state = preferences;
    final storage = _ref.read(localStorageProvider);
    await storage.saveUserPreferences(preferences);
  }

  Future<void> setMainCountry(String countryCode) async {
    await updatePreferences(state.copyWith(mainCountryCode: countryCode));
  }

  Future<void> setPreferredCategories(List<String> categories) async {
    await updatePreferences(state.copyWith(preferredCategories: categories));
  }

  Future<void> toggleDarkMode() async {
    await updatePreferences(
      state.copyWith(darkModeEnabled: !state.darkModeEnabled),
    );
  }

  Future<void> toggleNotifications() async {
    await updatePreferences(
      state.copyWith(notificationsEnabled: !state.notificationsEnabled),
    );
  }

  Future<void> setLanguage(String languageCode) async {
    await updatePreferences(state.copyWith(languageCode: languageCode));
  }

  Future<void> resetPreferences() async {
    final storage = _ref.read(localStorageProvider);
    await storage.clearAll();
    state = UserPreferences.defaults();
  }
}

final onboardingDoneProvider =
    StateNotifierProvider<OnboardingDoneNotifier, bool>((ref) {
  return OnboardingDoneNotifier(ref);
});

class OnboardingDoneNotifier extends StateNotifier<bool> {
  final Ref _ref;

  OnboardingDoneNotifier(this._ref) : super(false) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await _ref.read(sharedPreferencesProvider.future);
    state = LocalStorageService(prefs).isOnboardingCompleted;
  }

  Future<void> complete() async {
    final storage = _ref.read(localStorageProvider);
    await storage.setOnboardingCompleted(true);
    state = true;
  }

  Future<void> reset() async {
    state = false;
  }
}

final onboardingNotifierProvider =
    Provider<OnboardingNotifier>((ref) => OnboardingNotifier(ref));

class OnboardingNotifier {
  final Ref _ref;

  OnboardingNotifier(this._ref);

  Future<void> completeOnboarding() async {
    await _ref.read(onboardingDoneProvider.notifier).complete();
  }
}
