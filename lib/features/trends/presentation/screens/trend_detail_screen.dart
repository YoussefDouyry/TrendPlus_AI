import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/state/view_state.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/error_view.dart';
import '../../data/models/trend_model.dart';
import '../providers/trend_provider.dart';
import '../widgets/article_card.dart';
import '../widgets/score_badge.dart';
import '../widgets/trend_type_badge.dart';

class TrendDetailScreen extends ConsumerWidget {
  final int trendId;

  const TrendDetailScreen({super.key, required this.trendId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(trendDetailProvider(trendId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail tendance'),
        actions: [
          if (state.status == ViewStatus.success)
            IconButton(
              icon: const Icon(Icons.share),
              onPressed: () {
                final trend = state.data!;
                Share.share('${trend.title}\n\n${trend.summary}');
              },
            ),
        ],
      ),
      body: _buildBody(context, ref, state),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    ViewState<Trend> state,
  ) {
    switch (state.status) {
      case ViewStatus.initial:
      case ViewStatus.loading:
        return const AppLoader();
      case ViewStatus.error:
        return ErrorView(
          message: state.errorMessage ??
              'Une erreur est survenue. Réessayez plus tard.',
          onRetry: () =>
              ref.read(trendDetailProvider(trendId).notifier).load(),
        );
      case ViewStatus.empty:
        return const Center(child: Text('Tendance introuvable'));
      case ViewStatus.success:
        final trend = state.data!;
        final dateFormat = DateFormat('dd MMMM yyyy à HH:mm', 'fr');

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                trend.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  TrendTypeBadge(trendType: trend.trendType),
                  ScoreBadge(score: trend.importanceScore),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Résumé IA',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                trend.summary,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 20),
              _infoRow(Icons.public, 'Pays', trend.countryName),
              _infoRow(Icons.category, 'Catégorie', trend.category),
              _infoRow(
                Icons.access_time,
                'Détecté le',
                dateFormat.format(trend.detectedAt),
              ),
              if (trend.articles.isNotEmpty) ...[
                const SizedBox(height: 24),
                Text(
                  'Articles liés',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 12),
                ...trend.articles.asMap().entries.map(
                      (entry) => ArticleCard(
                        article: entry.value,
                        index: entry.key + 1,
                      ),
                    ),
              ],
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Share.share('${trend.title}\n\n${trend.summary}');
                      },
                      icon: const Icon(Icons.share),
                      label: const Text('Partager'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Tendance sauvegardée (V2)'),
                          ),
                        );
                      },
                      icon: const Icon(Icons.bookmark_outline),
                      label: const Text('Sauvegarder'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
    }
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: 8),
          Text('$label : ', style: const TextStyle(fontWeight: FontWeight.w600)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
