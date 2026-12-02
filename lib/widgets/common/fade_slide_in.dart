import 'package:flutter/material.dart';

import '../../theme/theme.dart';

/// Plays a one-time fade and slight upward slide when first shown.
/// Shows the end state immediately when the system asks for reduced motion.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration duration;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 700),
  });

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: duration,
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(
          offset: Offset(0, (1 - v) * AppTheme.spacingMd),
          child: child,
        ),
      ),
    );
  }
}
