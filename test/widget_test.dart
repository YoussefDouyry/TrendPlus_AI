import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:trendpulse_ai/core/widgets/empty_view.dart';
import 'package:trendpulse_ai/core/widgets/error_view.dart';
import 'package:trendpulse_ai/features/trends/data/models/trend_model.dart';
import 'package:trendpulse_ai/features/trends/presentation/widgets/trend_card.dart';

void main() {
  final sampleTrend = Trend(
    id: 1,
    title: 'Hausse du prix du pétrole',
    summary: 'Le prix du pétrole augmente.',
    countryCode: 'WORLD',
    countryName: 'Monde',
    category: 'ECONOMY',
    trendType: 'RISING',
    importanceScore: 88,
    detectedAt: DateTime(2026, 6, 23, 10),
  );

  group('TrendCard widget', () {
    testWidgets('shouldDisplayTrendTitleAndSummary', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TrendCard(trend: sampleTrend),
          ),
        ),
      );

      expect(find.text('Hausse du prix du pétrole'), findsOneWidget);
      expect(find.text('Le prix du pétrole augmente.'), findsOneWidget);
      expect(find.text('Rising'), findsOneWidget);
      expect(find.textContaining('Score 88'), findsOneWidget);
    });
  });

  group('ErrorView widget', () {
    testWidgets('shouldDisplayErrorMessageAndRetryButton', (tester) async {
      var retried = false;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ErrorView(
              message: 'Test error message',
              onRetry: () => retried = true,
            ),
          ),
        ),
      );

      expect(find.text('Test error message'), findsOneWidget);
      expect(find.text('Réessayer'), findsOneWidget);

      await tester.tap(find.text('Réessayer'));
      expect(retried, isTrue);
    });
  });

  group('EmptyView widget', () {
    testWidgets('shouldDisplayEmptyMessage', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: EmptyView(message: 'No data available'),
          ),
        ),
      );

      expect(find.text('No data available'), findsOneWidget);
      expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
    });
  });
}
