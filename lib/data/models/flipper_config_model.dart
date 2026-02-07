import '../../domain/entities/flip_config_entity.dart';

/// Data model for flipper configuration
class FlipperConfigModel {
  final List<String> items;
  final int flipCount;
  final int flipDelay;
  
  const FlipperConfigModel({
    required this.items,
    required this.flipCount,
    required this.flipDelay,
  });
  
  /// Create from JSON
  factory FlipperConfigModel.fromJson(Map<String, dynamic> json) {
    final itemsList = (json['items'] as List?)
        ?.map((item) => item['text'] as String? ?? '')
        .where((text) => text.isNotEmpty)
        .toList() ?? [];
    
    return FlipperConfigModel(
      items: itemsList,
      flipCount: json['flip_count'] as int? ?? 1,
      flipDelay: json['flip_delay'] as int? ?? 2000,
    );
  }
  
  /// Convert to domain entity
  FlipConfigEntity toEntity() {
    return FlipConfigEntity(
      items: items,
      flipCount: flipCount,
      flipDelay: flipDelay,
    );
  }
}
