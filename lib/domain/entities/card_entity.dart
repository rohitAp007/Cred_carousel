import 'package:equatable/equatable.dart';
import 'flip_config_entity.dart';

/// Domain entity representing a card
class CardEntity extends Equatable {
  final String title;
  final String subTitle;
  final String paymentAmount;
  final String logoUrl;
  final String? footerText;
  final FlipConfigEntity? flipperConfig;
  
  const CardEntity({
    required this.title,
    required this.subTitle,
    required this.paymentAmount,
    required this.logoUrl,
    this.footerText,
    this.flipperConfig,
  });
  
  @override
  List<Object?> get props => [
    title,
    subTitle,
    paymentAmount,
    logoUrl,
    footerText,
    flipperConfig,
  ];
}
