import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';
import '../../domain/entities/flip_config_entity.dart';

/// Footer section with conditional flip animation
class FooterSection extends StatefulWidget {
  final FlipConfigEntity? flipConfig;
  final String? footerText;
  
  const FooterSection({
    super.key,
    this.flipConfig,
    this.footerText,
  });
  
  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection> {
  Timer? _timer;
  int _currentIndex = 0;
  
  @override
  void initState() {
    super.initState();
    if (widget.flipConfig != null && widget.flipConfig!.items.isNotEmpty) {
      _startFlipping();
    }
  }
  
  void _startFlipping() {
    final flipConfig = widget.flipConfig!;
    _timer = Timer.periodic(
      Duration(milliseconds: flipConfig.flipDelay),
      (timer) {
        if (mounted) {
          setState(() {
            _currentIndex = (_currentIndex + 1) % flipConfig.items.length;
          });
        }
      },
    );
  }
  
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    // If no flipper config, show static text
    if (widget.flipConfig == null || widget.flipConfig!.items.isEmpty) {
      return Text(
        widget.footerText?.toUpperCase() ?? '',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFFFF4545), // CRED signature red
          letterSpacing: 0.5,
        ),
      );
    }
    
    // Show animated flip
    return AnimatedSwitcher(
      duration: AnimationConstants.flipDuration,
      transitionBuilder: (Widget child, Animation<double> animation) {
        // 3D Y-axis rotation effect
        final rotateAnim = Tween<double>(begin: math.pi / 2, end: 0.0).animate(
          CurvedAnimation(parent: animation, curve: Curves.easeInOut),
        );
        
        return AnimatedBuilder(
          animation: rotateAnim,
          child: child,
          builder: (context, child) {
            final angle = rotateAnim.value;
            return Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001) // Perspective
                ..rotateX(angle),
              alignment: Alignment.center,
              child: child,
            );
          },
        );
      },
      child: Text(
        widget.flipConfig!.items[_currentIndex].toUpperCase(),
        key: ValueKey<int>(_currentIndex),
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Color(0xFFFF4545), // CRED signature red
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
