import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cred_carousel/domain/entities/card_entity.dart';
import 'package:cred_carousel/presentation/bloc/carousel_bloc.dart';
import 'package:cred_carousel/presentation/bloc/carousel_state.dart';
import 'package:cred_carousel/presentation/screens/carousel_screen.dart';

class MockCarouselBloc extends Mock implements CarouselBloc {}

void main() {
  late MockCarouselBloc mockBloc;

  setUp(() {
    mockBloc = MockCarouselBloc();
    when(() => mockBloc.close()).thenAnswer((_) async {});
  });

  tearDown(() {
    mockBloc.close();
  });

  Widget createTestWidget() {
    return MaterialApp(
      home: BlocProvider<CarouselBloc>.value(
        value: mockBloc,
        child: const CarouselScreen(),
      ),
    );
  }

  group('CarouselScreen', () {
    testWidgets('shows loading indicator on CarouselLoading state', (tester) async {
      when(() => mockBloc.state).thenReturn(const CarouselLoading());
      when(() => mockBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(createTestWidget());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
    });

    testWidgets('shows error message on CarouselError state', (tester) async {
      when(() => mockBloc.state).thenReturn(const CarouselError('Test error'));
      when(() => mockBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(createTestWidget());

      expect(find.text('Test error'), findsOneWidget);
      expect(find.byIcon(Icons.error_outline), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('shows initial state with instruction text', (tester) async {
      when(() => mockBloc.state).thenReturn(const CarouselInitial());
      when(() => mockBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(createTestWidget());

      expect(find.text('Tap the button to load cards'), findsOneWidget);
      expect(find.byIcon(Icons.credit_card), findsOneWidget);
    });

    testWidgets('shows carousel on CarouselLoaded state', (tester) async {
      const testCards = [
        CardEntity(
          title: 'Test Card',
          subTitle: 'Subtitle',
          paymentAmount: '₹1,000',
          logoUrl: 'https://example.com/test.png',
        ),
      ];

      when(() => mockBloc.state).thenReturn(const CarouselLoaded(testCards));
      when(() => mockBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(createTestWidget());

      expect(find.byType(PageView), findsOneWidget);
    });

    testWidgets('has floating action button', (tester) async {
      when(() => mockBloc.state).thenReturn(const CarouselInitial());
      when(() => mockBloc.stream).thenAnswer((_) => const Stream.empty());

      await tester.pumpWidget(createTestWidget());

      expect(find.byType(FloatingActionButton), findsOneWidget);
    });
  });
}
