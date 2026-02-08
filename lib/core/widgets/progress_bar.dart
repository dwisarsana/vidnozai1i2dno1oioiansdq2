import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';

class ProgressBar extends StatelessWidget {
  final double progress; // 0.0 to 1.0
  final double height;
  final Color? color;
  final Color? backgroundColor;

  const ProgressBar({
    Key? key,
    required this.progress,
    this.height = 4.0,
    this.color,
    this.backgroundColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: AppRadius.bpill,
      ),
      child: FractionallySizedBox(
        widthFactor: progress.clamp(0.0, 1.0),
        alignment: Alignment.centerLeft,
        child: Container(
          decoration: BoxDecoration(
            color: color ?? AppColors.primary,
            borderRadius: AppRadius.bpill,
            boxShadow: [
              BoxShadow(
                color: (color ?? AppColors.primary).withOpacity(0.5),
                blurRadius: 6,
                spreadRadius: 0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
