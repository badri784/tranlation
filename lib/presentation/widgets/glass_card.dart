/// Reusable glassmorphism card widget.
///
/// Wraps any [child] in a frosted-glass container with a blurred
/// backdrop, translucent fill, and gradient border. Used as the
/// visual foundation for input/output cards and other surfaces.
library;

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:translations/core/theme/app_theme.dart';

/// A card with a frosted-glass effect.
class GlassCard extends StatelessWidget {
  /// The widget to display inside the glass card.
  final Widget child;

  /// Optional padding override (defaults to 20px all sides).
  final EdgeInsetsGeometry padding;

  /// Optional border color override.
  final Color? borderColor;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          decoration: glassDecoration(borderColor: borderColor),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
