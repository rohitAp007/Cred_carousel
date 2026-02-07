import 'package:dartz/dartz.dart';
import '../../core/error/failures.dart';
import '../../domain/entities/card_entity.dart';
import '../../domain/repositories/carousel_repository.dart';
import '../datasources/carousel_remote_datasource.dart';

/// Implementation of carousel repository
class CarouselRepositoryImpl implements CarouselRepository {
  final CarouselRemoteDataSource remoteDataSource;
  
  CarouselRepositoryImpl({required this.remoteDataSource});
  
  @override
  Future<Either<Failure, List<CardEntity>>> getCards() async {
    try {
      final cardModels = await remoteDataSource.fetchCards();
      final cardEntities = cardModels.map((model) => model.toEntity()).toList();
      return Right(cardEntities);
    } on Exception catch (e) {
      // Determine failure type based on error message
      if (e.toString().contains('timeout') || 
          e.toString().contains('connection')) {
        return const Left(NetworkFailure('Network error. Please check your connection.'));
      } else if (e.toString().contains('Status code')) {
        return const Left(ServerFailure('Server error. Please try again later.'));
      } else {
        return Left(ServerFailure('Unexpected error: ${e.toString()}'));
      }
    }
  }
}
