import 'package:dartz/dartz.dart';
import '../entities/card_entity.dart';
import '../../core/error/failures.dart';

/// Abstract repository contract for carousel data
abstract class CarouselRepository {
  Future<Either<Failure, List<CardEntity>>> getCards();
}
