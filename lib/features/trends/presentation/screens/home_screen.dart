import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/state/view_state.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../providers/trend_provider.dart';
import '../widgets/trend_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeProvider);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.read(homeProvider.notifier).refresh(),
          child: _buildBody(context, ref, state),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    ViewState<HomeData> state,
  ) {
    switch (state.status) {
      case ViewStatus.initial:
      case ViewStatus.loading:
        return const CustomScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(child: AppLoader(message: 'Chargement...')),
          ],
        );
      case ViewStatus.error:
        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              child: ErrorView(
                message: state.errorMessage ??
                    'Impossible de charger les tendances. Vérifiez votre connexion.',
                onRetry: () => ref.read(homeProvider.notifier).refresh(),
              ),
            ),
          ],
        );
      case ViewStatus.empty:
        return const CustomScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverFillRemaining(
              child: EmptyView(message: 'Aucune tendance disponible.'),
            ),
          ],
        );
      case ViewStatus.success:
        final data = state.data!;
        return CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bonjour 👋',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Voici les tendances importantes maintenant',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ],
                ),
              ),
            ),
            if (data.globalTrends.isNotEmpty)
              _section(
                context,
                '🔥 Tendances mondiales',
                data.globalTrends,
              ),
            if (data.countryTrends.isNotEmpty)
              _section(
                context,
                data.countryCode == 'WORLD'
                    ? '📍 Tendances régionales'
                    : '📍 Tendances — ${data.countryName}',
                data.countryTrends,
              ),
            if (data.quickTrends.isNotEmpty)
              _section(
                context,
                '⚡ Tendances rapides',
                data.quickTrends,
              ),
            if (data.importantNews.isNotEmpty)
              _section(
                context,
                '📰 Actualités importantes',
                data.importantNews,
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        );
    }
  }

  Widget _section(BuildContext context, String title, List trends) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
            child: Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: trends
                  .map<Widget>((t) => TrendCard(trend: t))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
