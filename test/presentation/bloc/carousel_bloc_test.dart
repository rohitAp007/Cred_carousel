import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dartz/dartz.dart';
import 'package:cred_carousel/core/error/failures.dart';
import 'package:cred_carousel/domain/entities/card_entity.dart';
import 'package:cred_carousel/domain/repositories/carousel_repository.dart';
import 'package:cred_carousel/presentation/bloc/carousel_bloc.dart';
import 'package:cred_carousel/presentation/bloc/carousel_event.dart';
import 'package:cred_carousel/presentation/bloc/carousel_state.dart';

class MockCarouselRepository extends Mock implements CarouselRepository {}

void main() {
  late CarouselBloc bloc;
  late MockCarouselRepository mockRepository;

  setUp(() {
    mockRepository = MockCarouselRepository();
    bloc = CarouselBloc(repository: mockRepository);
  });

  tearDown(() {
    bloc.close();
  });

  group('CarouselBloc', () {
    const testCards = [
      CardEntity(
        title: 'Bank 1',
        subTitle: 'XXXX 1111',
        paymentAmount: '₹1,000',
        logoUrl: 'logo1.png',
      ),
      CardEntity(
        title: 'Bank 2',
        subTitle: 'XXXX 2222',
        paymentAmount: '₹2,000',
        logoUrl: 'logo2.png',
      ),
    ];

    test('initial state should be CarouselInitial', () {
      expect(bloc.state, const CarouselInitial());
    });

    blocTest<CarouselBloc, CarouselState>(
      'emits [Loading, Loaded] when FetchCarouselData succeeds',
      build: () {
        when(() => mockRepository.getCards())
            .thenAnswer((_) async => const Right(testCards));
        return bloc;
      },
      act: (bloc) => bloc.add(const FetchCarouselData()),
      expect: () => [
        const CarouselLoading(),
        const CarouselLoaded(testCards),
      ],
    );

    blocTest<CarouselBloc, CarouselState>(
      'emits [Loading, Error] when FetchCarouselData fails',
      build: () {
        when(() => mockRepository.getCards())
            .thenAnswer((_) async => const Left(ServerFailure('Server error')));
        return bloc;
      },
      act: (bloc) => bloc.add(const FetchCarouselData()),
      expect: () => [
        const CarouselLoading(),
        const CarouselError('Server error'),
      ],
    );

    blocTest<CarouselBloc, CarouselState>(
      'Loaded state contains correct number of cards',
      build: () {
        when(() => mockRepository.getCards())
            .thenAnswer((_) async => const Right(testCards));
        return bloc;
      },
      act: (bloc) => bloc.add(const FetchCarouselData()),
      verify: (bloc) {
        final state = bloc.state;
        if (state is CarouselLoaded) {
          expect(state.cards.length, 2);
        }
      },
    );
  });
}
