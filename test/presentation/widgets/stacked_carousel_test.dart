import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cred_carousel/domain/entities/card_entity.dart';
import 'package:cred_carousel/domain/entities/flip_config_entity.dart';
import 'package:cred_carousel/presentation/widgets/stacked_carousel.dart';

void main() {
  group('StackedCarousel', () {
    testWidgets('renders PageView for 2 items without transforms', (tester) async {
      const testCards = [
        CardEntity(
          title: 'Card 1',
          subTitle: 'Subtitle 1',
          paymentAmount: '₹1,000',
          logoUrl: 'https://example.com/1.png',
        ),
        CardEntity(
          title: 'Card 2',
          subTitle: 'Subtitle 2',
          paymentAmount: '₹2,000',
          logoUrl: 'https://example.com/2.png',
        ),
      ];

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StackedCarousel(cards: testCards),
          ),
        ),
      );

      expect(find.byType(PageView), findsOneWidget);
      expect(find.text('Card 1'), findsOneWidget);
    });

    testWidgets('renders PageView for 9 items with transforms', (tester) async {
      final testCards = List.generate(
        9,
        (index) => CardEntity(
          title: 'Card $index',
          subTitle: 'Subtitle $index',
          paymentAmount: '₹${index * 1000}',
          logoUrl: 'https://example.com/$index.png',
        ),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StackedCarousel(cards: testCards),
          ),
        ),
      );

      expect(find.byType(PageView), findsOneWidget);
      // First card should be visible
      expect(find.text('Card 0'), findsOneWidget);
    });

    testWidgets('card with flipperConfig shows AnimatedSwitcher', (tester) async {
      const testCard = CardEntity(
        title: 'Test Card',
        subTitle: 'Test Subtitle',
        paymentAmount: '₹1,000',
        logoUrl: 'https://example.com/test.png',
        flipperConfig: FlipConfigEntity(
          items: ['Text 1', 'Text 2'],
          flipCount: 1,
          flipDelay: 2000,
        ),
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StackedCarousel(cards: [testCard]),
          ),
        ),
      );

      expect(find.byType(AnimatedSwitcher), findsOneWidget);
    });

    testWidgets('card without flipperConfig shows static text', (tester) async {
      const testCard = CardEntity(
        title: 'Test Card',
        subTitle: 'Test Subtitle',
        paymentAmount: '₹1,000',
        logoUrl: 'https://example.com/test.png',
        footerText: 'DUE TODAY',
      );

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: StackedCarousel(cards: [testCard]),
          ),
        ),
      );

      // Wait for widget to build
      await tester.pump();
      
      // Footer text should be present
      expect(find.textContaining('DUE TODAY'), findsOneWidget);
    });
  });
}
