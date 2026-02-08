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

  const GlassSurface({
    Key? key,
    required this.child,
    this.borderRadius,
    this.width,
    this.height,
    this.padding,
    this.onTap,
    this.withBorder = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? AppRadius.blg;

    Widget content = Container(
      width: width,
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: AppColors.surfaceGlass,
        borderRadius: br,
        gradient: AppGradients.glass,
        border: withBorder ? Border.all(
          color: Colors.white.withOpacity(0.1),
          width: 1,
        ) : null,
      ),
      child: child,
    );

    // Backdrop filter for blur effect
    content = ClipRRect(
      borderRadius: br,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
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
