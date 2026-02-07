import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/carousel_repository.dart';
import 'carousel_event.dart';
import 'carousel_state.dart';

/// Bloc for managing carousel state
class CarouselBloc extends Bloc<CarouselEvent, CarouselState> {
  final CarouselRepository repository;
  
  CarouselBloc({required this.repository}) : super(const CarouselInitial()) {
    on<FetchCarouselData>(_onFetchCarouselData);
  }
  
  Future<void> _onFetchCarouselData(
    FetchCarouselData event,
    Emitter<CarouselState> emit,
  ) async {
    emit(const CarouselLoading());
    
    final result = await repository.getCards();
    
    result.fold(
      (failure) => emit(CarouselError(failure.message)),
      (cards) => emit(CarouselLoaded(cards)),
    );
  }
}
