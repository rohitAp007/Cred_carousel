/// Animation-related constants
class AnimationConstants {
  // Stacking effect constants - Perfect CRED match with 2 full cards visible
  static const double scaleReductionFactor = 0.08;
  static const double minScale = 0.88;
  static const double yOffset = -280.0; // Hide cards 3+ with tiny peeks
  static const double opacityReductionFactor = 0.03;
  static const double minOpacity = 0.94;
  
  // Flip animation
  static const Duration flipDuration = Duration(milliseconds: 300);
  
  // Page view - Show exactly 2 full cards (CRED reference State 2)
  static const double viewportFraction = 0.45;
}
