import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:cred_carousel/data/datasources/carousel_remote_datasource.dart';
import 'package:cred_carousel/data/repositories/carousel_repository_impl.dart';
import 'package:cred_carousel/data/models/card_model.dart';

class MockCarouselRemoteDataSource extends Mock implements CarouselRemoteDataSource {}

void main() {
  late CarouselRepositoryImpl repository;
  late MockCarouselRemoteDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockCarouselRemoteDataSource();
    repository = CarouselRepositoryImpl(remoteDataSource: mockDataSource);
  });

  group('CarouselRepositoryImpl', () {
    const testCardModel = CardModel(
      title: 'Test Bank',
      subTitle: 'XXXX 1234',
      paymentAmount: '₹1,000',
      logoUrl: 'https://example.com/logo.png',
      footerText: 'DUE TODAY',
    );

    test('should return list of entities on success', () async {
      when(() => mockDataSource.fetchCards())
          .thenAnswer((_) async => [testCardModel]);

      final result = await repository.getCards();

      expect(result.isRight(), true);
      result.fold(
        (failure) => fail('Should not fail'),
        (cards) {
          expect(cards.length, 1);
          expect(cards[0].title, 'Test Bank');
        },
      );
    });

    test('should return NetworkFailure on timeout', () async {
      when(() => mockDataSource.fetchCards())
          .thenThrow(Exception('timeout occurred'));

      final result = await repository.getCards();

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure.message, contains('Network error')),
        (cards) => fail('Should fail'),
      );
    });

    test('should return ServerFailure on API error', () async {
      when(() => mockDataSource.fetchCards())
          .thenThrow(Exception('Status code: 500'));

      final result = await repository.getCards();

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure.message, contains('Server error')),
        (cards) => fail('Should fail'),
      );
    });
  });
}
