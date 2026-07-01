import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../preferences/presentation/providers/preferences_provider.dart';
import '../../trends/data/datasources/mock_trend_data.dart';

class AlertsScreen extends ConsumerWidget {
  const AlertsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(preferencesProvider);
    final categories = MockTrendData.categories;
    final countries = MockTrendData.countries;

    final followedCountries = countries
        .where((c) => c.code == prefs.mainCountryCode)
        .toList();
    final followedCategories = categories
        .where((c) => prefs.preferredCategories.contains(c.code))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Alertes')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text('Notifications activées'),
            subtitle: const Text('Recevoir des alertes push'),
            value: prefs.notificationsEnabled,
            onChanged: (_) =>
                ref.read(preferencesProvider.notifier).toggleNotifications(),
          ),
          const Divider(height: 32),
          Text(
            'Notifications récentes',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          _mockNotification(
            context,
            'Nouvelle tendance critique',
            'Une tendance importante vient d\'apparaître en France.',
            Icons.warning_amber,
          ),
          _mockNotification(
            context,
            'Hausse du pétrole',
            'Le prix du pétrole continue d\'augmenter.',
            Icons.trending_up,
          ),
          const SizedBox(height: 24),
          Text(
            'Pays suivis',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          if (followedCountries.isEmpty)
            const Text('Aucun pays suivi')
          else
            Wrap(
              spacing: 8,
              children: followedCountries
                  .map(
                    (c) => Chip(
                      label: Text('${c.flag} ${c.name}'),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 24),
          Text(
            'Catégories suivies',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: followedCategories
                .map(
                  (c) => FilterChip(
                    label: Text('${c.icon} ${c.name}'),
                    selected: true,
                    onSelected: null,
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _mockNotification(
    BuildContext context,
    String title,
    String body,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(child: Icon(icon)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(body),
        trailing: Text(
          'Il y a 2h',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}
