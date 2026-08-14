import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../preferences/presentation/providers/preferences_provider.dart';
import '../../trends/data/datasources/mock_trend_data.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prefs = ref.watch(preferencesProvider);
    final countries = MockTrendData.countries;
    final categories = MockTrendData.categories;

    final country = countries.firstWhere(
      (c) => c.code == prefs.mainCountryCode,
      orElse: () => countries.first,
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.public),
            title: const Text('Pays principal'),
            subtitle: Text('${country.flag} ${country.name}'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/country-selection'),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text('Langue préférée'),
            subtitle: Text(prefs.languageCode == 'fr' ? 'Français' : 'English'),
            trailing: DropdownButton<String>(
              value: prefs.languageCode,
              underline: const SizedBox(),
              items: const [
                DropdownMenuItem(value: 'fr', child: Text('FR')),
                DropdownMenuItem(value: 'en', child: Text('EN')),
              ],
              onChanged: (value) {
                if (value != null) {
                  ref.read(preferencesProvider.notifier).setLanguage(value);
                }
              },
            ),
          ),
          ListTile(
            leading: const Icon(Icons.category),
            title: const Text('Catégories préférées'),
            subtitle: Text(
              prefs.preferredCategories
                  .map(
                    (code) => categories
                        .firstWhere(
                          (c) => c.code == code,
                          orElse: () => categories.first,
                        )
                        .name,
                  )
                  .join(', '),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.push('/category-selection'),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text('Mode sombre'),
            value: prefs.darkModeEnabled,
            onChanged: (_) =>
                ref.read(preferencesProvider.notifier).toggleDarkMode(),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications),
            title: const Text('Notifications activées'),
            value: prefs.notificationsEnabled,
            onChanged: (_) =>
                ref.read(preferencesProvider.notifier).toggleNotifications(),
          ),
          const Divider(height: 32),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text('À propos'),
            subtitle: const Text('TrendPulse AI v1.0.0'),
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: 'TrendPulse AI',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2026 TrendPulse',
                children: const [
                  Text(
                    'Application de veille des tendances mondiales avec résumés IA.',
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('Réinitialiser'),
                  content: const Text(
                    'Voulez-vous réinitialiser toutes vos préférences ?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: const Text('Annuler'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.pop(ctx, true),
                      child: const Text('Réinitialiser'),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                await ref.read(preferencesProvider.notifier).resetPreferences();
                await ref.read(onboardingDoneProvider.notifier).reset();
                if (context.mounted) {
                  context.go('/onboarding');
                }
              }
            },
            icon: const Icon(Icons.restart_alt),
            label: const Text('Réinitialiser les préférences'),
          ),
        ],
      ),
    );
  }
}
