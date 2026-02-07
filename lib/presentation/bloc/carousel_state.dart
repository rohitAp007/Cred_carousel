import 'package:equatable/equatable.dart';
import '../../domain/entities/card_entity.dart';

/// Base class for carousel states
sealed class CarouselState extends Equatable {
  const CarouselState();
  
  @override
  List<Object> get props => [];
}

/// Initial state
class CarouselInitial extends CarouselState {
  const CarouselInitial();
}

/// Loading state
class CarouselLoading extends CarouselState {
  const CarouselLoading();
}

/// Loaded state with data
class CarouselLoaded extends CarouselState {
  final List<CardEntity> cards;
  
  const CarouselLoaded(this.cards);
  
  @override
  List<Object> get props => [cards];
}

/// Error state
class CarouselError extends CarouselState {
  final String message;
  
  const CarouselError(this.message);
  
  @override
  List<Object> get props => [message];
}
