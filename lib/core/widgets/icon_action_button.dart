import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'glass_surface.dart';

class IconActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? iconColor;
  final bool isDestructive;
  final double size;

  const IconActionButton({
    Key? key,
    required this.icon,
    required this.onPressed,
    this.iconColor,
    this.isDestructive = false,
    this.size = 44,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: GlassSurface(
        borderRadius: BorderRadius.circular(size / 2),
        padding: EdgeInsets.zero,
        onTap: onPressed,
        child: Center(
          child: Icon(
            icon,
            size: size * 0.5,
            color: isDestructive ? AppColors.error : (iconColor ?? AppColors.textPrimary),
          ),
        ),
      ),
    );
  }
}
