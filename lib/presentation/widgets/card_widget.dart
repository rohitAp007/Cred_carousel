import 'package:flutter/material.dart';
import '../../domain/entities/card_entity.dart';
import 'footer_section.dart';

/// Card widget displaying bill information
class CardWidget extends StatelessWidget {
  final CardEntity card;
  final bool applyTransform;

  const CardWidget({
    super.key,
    required this.card,
    this.applyTransform = false,
  });

  @override
  Widget build(BuildContext context) {
    final cardContent = Container(
      height: applyTransform
          ? 260
          : null, // Fixed height for stacked, flexible for simple layout
      margin: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: applyTransform ? 0 : 0, // No vertical margin for stacking
      ),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, 2),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo (square with rounded corners)
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    card.logoUrl,
                    width: 44,
                    height: 44,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        width: 44,
                        height: 44,
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.image,
                          size: 20,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 12),

              // Title and Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      card.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      card.subTitle,
                      style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),

              // Payment Button
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Pay ${card.paymentAmount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Footer with conditional flip (aligned to right)
          Align(
            alignment: Alignment.centerRight,
            child: FooterSection(
              flipConfig: card.flipperConfig,
              footerText: card.footerText,
            ),
          ),
        ],
      ),
    ); // Closes Container

    // If transform should be applied, wrap in RepaintBoundary
    if (applyTransform) {
      return RepaintBoundary(child: cardContent);
    }

    return cardContent;
  }
}
