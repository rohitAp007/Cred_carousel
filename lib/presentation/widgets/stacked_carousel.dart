import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';
import '../../domain/entities/card_entity.dart';
import 'card_widget.dart';

/// Stacked carousel with vertical swipe
class StackedCarousel extends StatefulWidget {
  final List<CardEntity> cards;

  const StackedCarousel({super.key, required this.cards});

  @override
  State<StackedCarousel> createState() => _StackedCarouselState();
}

class _StackedCarouselState extends State<StackedCarousel> {
  late PageController _pageController;
  double _currentPage = 0.0;

  @override
  void initState() {
    super.initState();

    // Use viewport fraction only for more than 2 items
    if (widget.cards.length > 2) {
      _pageController = PageController(
        viewportFraction: AnimationConstants.viewportFraction,
      );
    } else {
      _pageController = PageController();
    }

    _pageController.addListener(() {
      setState(() {
        _currentPage = _pageController.page ?? 0.0;
      });
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // For <= 2 items, show simple vertical layout without PageView
    if (widget.cards.length <= 2) {
      return _buildSimpleLayout();
    }

    // For > 2 items, show stacked carousel
    return PageView.builder(
      scrollDirection: Axis.vertical,
      controller: _pageController,
      physics:
          const BouncingScrollPhysics(), // Smoother scroll for peel-away effect
      itemCount: widget.cards.length,
      itemBuilder: (context, index) {
        return _buildStackedCard(index);
      },
    );
  }

  /// Simple layout for <= 2 items
  Widget _buildSimpleLayout() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 16),
      itemCount: widget.cards.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: CardWidget(card: widget.cards[index], applyTransform: false),
        );
      },
    );
  }

  Widget _buildStackedCard(int index) {
    final card = widget.cards[index];
    final diff = index - _currentPage;

    // Calculate transformation values with active card emphasis
    // Active card (diff = 0) gets scale of 1.0, others scale down
    final scale = (1 - diff.abs() * AnimationConstants.scaleReductionFactor)
        .clamp(AnimationConstants.minScale, 1.0);

    final translateY = diff * AnimationConstants.yOffset;
    final opacity = (1 - diff.abs() * AnimationConstants.opacityReductionFactor)
        .clamp(AnimationConstants.minOpacity, 1.0);

    return Transform.translate(
      offset: Offset(0, translateY),
      child: Transform.scale(
        scale: scale,
        alignment: Alignment.center, // Scale from center for smooth effect
        child: Opacity(
          opacity: opacity,
          child: CardWidget(card: card, applyTransform: true),
        ),
      ),
    );
  }
}
