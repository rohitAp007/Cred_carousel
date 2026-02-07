import 'package:equatable/equatable.dart';

/// Domain entity for flip configuration
class FlipConfigEntity extends Equatable {
  final List<String> items;
  final int flipCount;
  final int flipDelay;
  
  const FlipConfigEntity({
    required this.items,
    required this.flipCount,
    required this.flipDelay,
  });
  
  @override
  List<Object> get props => [items, flipCount, flipDelay];
}
