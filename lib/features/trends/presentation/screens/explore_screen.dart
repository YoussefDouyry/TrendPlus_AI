import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/state/view_state.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../data/datasources/mock_trend_data.dart';
import '../../data/models/trend_model.dart';
import '../providers/trend_provider.dart';
import '../widgets/trend_card.dart';

class ExploreScreen extends ConsumerWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(exploreProvider);
    final filters = ref.watch(exploreFiltersProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Explorer')),
      body: Column(
        children: [
          _FiltersBar(filters: filters),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () => ref.read(exploreProvider.notifier).refresh(),
              child: _buildContent(context, ref, state),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(
    BuildContext context,
    WidgetRef ref,
    ViewState<List<Trend>> state,
  ) {
    switch (state.status) {
      case ViewStatus.initial:
      case ViewStatus.loading:
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: const [
            SizedBox(height: 120),
            AppLoader(),
          ],
        );
      case ViewStatus.error:
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ErrorView(
              message: state.errorMessage ??
                  'Une erreur est survenue. Réessayez plus tard.',
              onRetry: () => ref.read(exploreProvider.notifier).refresh(),
            ),
          ],
        );
      case ViewStatus.empty:
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: const [
            SizedBox(height: 80),
            EmptyView(
              message: 'Aucune tendance trouvée pour ce filtre.',
              icon: Icons.filter_list_off,
            ),
          ],
        );
      case ViewStatus.success:
        final trends = state.data!;
        return ListView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          itemCount: trends.length,
          itemBuilder: (_, index) => TrendCard(trend: trends[index]),
        );
    }
  }
}

class _FiltersBar extends ConsumerWidget {
  final ExploreFilters filters;

  const _FiltersBar({required this.filters});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countries = MockTrendData.countries;
    final categories = MockTrendData.categories;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          _FilterDropdown<String?>(
            label: 'Pays',
            value: filters.countryCode,
            items: [
              const DropdownMenuItem(value: null, child: Text('Tous')),
              ...countries.map(
                (c) => DropdownMenuItem(
                  value: c.code,
                  child: Text('${c.flag} ${c.name}'),
                ),
              ),
            ],
            onChanged: (value) {
              final updated = filters.copyWith(
                countryCode: value,
                clearCountry: value == null,
              );
              ref.read(exploreFiltersProvider.notifier).state = updated;
              ref.read(exploreProvider.notifier).updateFilters(updated);
            },
          ),
          const SizedBox(width: 8),
          _FilterDropdown<String?>(
            label: 'Catégorie',
            value: filters.category,
            items: [
              const DropdownMenuItem(value: null, child: Text('Toutes')),
              ...categories.map(
                (c) => DropdownMenuItem(
                  value: c.code,
                  child: Text(c.name),
                ),
              ),
            ],
            onChanged: (value) {
              final updated = filters.copyWith(
                category: value,
                clearCategory: value == null,
              );
              ref.read(exploreFiltersProvider.notifier).state = updated;
              ref.read(exploreProvider.notifier).updateFilters(updated);
            },
          ),
          const SizedBox(width: 8),
          _FilterDropdown<String>(
            label: 'Période',
            value: filters.period,
            items: const [
              DropdownMenuItem(value: '1h', child: Text('1 heure')),
              DropdownMenuItem(value: '24h', child: Text('24 heures')),
              DropdownMenuItem(value: '7d', child: Text('7 jours')),
              DropdownMenuItem(value: '30d', child: Text('30 jours')),
            ],
            onChanged: (value) {
              if (value == null) return;
              final updated = filters.copyWith(period: value);
              ref.read(exploreFiltersProvider.notifier).state = updated;
              ref.read(exploreProvider.notifier).updateFilters(updated);
            },
          ),
          const SizedBox(width: 8),
          _FilterDropdown<String?>(
            label: 'Type',
            value: filters.trendType,
            items: const [
              DropdownMenuItem(value: null, child: Text('Tous')),
              DropdownMenuItem(value: 'RISING', child: Text('Rising')),
              DropdownMenuItem(value: 'STABLE', child: Text('Stable')),
              DropdownMenuItem(value: 'DECLINING', child: Text('Declining')),
              DropdownMenuItem(value: 'CRITICAL', child: Text('Critical')),
            ],
            onChanged: (value) {
              final updated = filters.copyWith(
                trendType: value,
                clearTrendType: value == null,
              );
              ref.read(exploreFiltersProvider.notifier).state = updated;
              ref.read(exploreProvider.notifier).updateFilters(updated);
            },
          ),
        ],
      ),
    );
  }
}

class _FilterDropdown<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          hint: Text(label),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}
