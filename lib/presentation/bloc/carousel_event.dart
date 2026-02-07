import 'package:equatable/equatable.dart';

/// Base class for carousel events
sealed class CarouselEvent extends Equatable {
  const CarouselEvent();
  
  @override
  List<Object> get props => [];
}

/// Event to trigger data fetching
class FetchCarouselData extends CarouselEvent {
  const FetchCarouselData();
}
