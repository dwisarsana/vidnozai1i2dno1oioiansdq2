import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_gradients.dart';

class GlassSurface extends StatelessWidget {
  final Widget child;
  final BorderRadius? borderRadius;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final bool withBorder;
  final double blur;

  const GlassSurface({
    Key? key,
    required this.child,
    this.borderRadius,
    this.width,
    this.height,
    this.padding,
    this.onTap,
    this.withBorder = true,
    this.blur = 20.0, // Increased default blur for "Frosted Glass" effect (10-20 rule)
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? AppRadius.blg;

    Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass, // Updated to ~70% opacity in AppColors
        borderRadius: br,
        gradient: AppGradients.glass, // Verify this gradient is subtle
        border: withBorder ? Border.all(
          color: AppColors.borderHighlight, // 0.5px white opacity as defined in AppColors
          width: 0.5, // Thin Borders rule
        ) : null,
      ),
      child: child,
    );

    // Backdrop filter for blur effect
    content = ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: content,
      ),
    );

    if (onTap != null) {
      return Material(
        color: Colors.transparent,
        borderRadius: br,
        child: InkWell(
          onTap: onTap,
          borderRadius: br,
          highlightColor: Colors.white.withOpacity(0.05),
          splashColor: Colors.white.withOpacity(0.1),
          child: content,
        ),
      );
    }

    return content;
  }
}
