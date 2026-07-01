import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/state/view_state.dart';
import '../../../../core/widgets/app_loader.dart';
import '../../../../core/widgets/empty_view.dart';
import '../../../../core/widgets/error_view.dart';
import '../../trends/data/models/trend_model.dart';
import '../../trends/presentation/widgets/trend_card.dart';
import 'providers/search_provider.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Recherche')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText:
                    'Rechercher une tendance, un pays, une actualité...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () {
                          _controller.clear();
                          ref.read(searchProvider.notifier).clear();
                          setState(() {});
                        },
                      )
                    : null,
              ),
              onChanged: (value) {
                setState(() {});
                ref.read(searchProvider.notifier).search(value);
              },
            ),
          ),
          Expanded(child: _buildResults(state)),
        ],
      ),
    );
  }

  Widget _buildResults(ViewState<List<Trend>> state) {
    switch (state.status) {
      case ViewStatus.initial:
        return const Center(
          child: Text('Tapez pour rechercher une tendance'),
        );
      case ViewStatus.loading:
        return const AppLoader(message: 'Recherche en cours...');
      case ViewStatus.error:
        return ErrorView(
          message: state.errorMessage ??
              'Une erreur est survenue. Réessayez plus tard.',
          onRetry: () =>
              ref.read(searchProvider.notifier).search(_controller.text),
        );
      case ViewStatus.empty:
        return const EmptyView(
          message: 'Aucun résultat pour cette recherche.',
          icon: Icons.search_off,
        );
      case ViewStatus.success:
        final results = state.data!;
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: results.length,
          itemBuilder: (_, index) => TrendCard(trend: results[index]),
        );
    }
  }
}
