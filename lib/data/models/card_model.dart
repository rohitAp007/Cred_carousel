import '../../domain/entities/card_entity.dart';
import 'flipper_config_model.dart';

/// Data model for card
class CardModel {
  final String title;
  final String subTitle;
  final String paymentAmount;
  final String logoUrl;
  final String? footerText;
  final FlipperConfigModel? flipperConfig;
  
  const CardModel({
    required this.title,
    required this.subTitle,
    required this.paymentAmount,
    required this.logoUrl,
    this.footerText,
    this.flipperConfig,
  });
  
  /// Create from JSON (nested structure)
  factory CardModel.fromJson(Map<String, dynamic> json) {
    final templateProps = json['template_properties'] as Map<String, dynamic>? ?? {};
    final body = templateProps['body'] as Map<String, dynamic>? ?? {};
    final logo = body['logo'] as Map<String, dynamic>? ?? {};
    
    // Parse optional flipper config
    FlipperConfigModel? flipperConfig;
    if (body.containsKey('flipper_config') && body['flipper_config'] != null) {
      flipperConfig = FlipperConfigModel.fromJson(
        body['flipper_config'] as Map<String, dynamic>,
      );
    }
    
    return CardModel(
      title: body['title'] as String? ?? '',
      subTitle: body['sub_title'] as String? ?? '',
      paymentAmount: body['payment_amount'] as String? ?? '',
      logoUrl: logo['url'] as String? ?? '',
      footerText: body['footer_text'] as String?,
      flipperConfig: flipperConfig,
    );
  }
  
  /// Convert to domain entity
  CardEntity toEntity() {
    return CardEntity(
      title: title,
      subTitle: subTitle,
      paymentAmount: paymentAmount,
      logoUrl: logoUrl,
      footerText: footerText,
      flipperConfig: flipperConfig?.toEntity(),
    );
  }
}
