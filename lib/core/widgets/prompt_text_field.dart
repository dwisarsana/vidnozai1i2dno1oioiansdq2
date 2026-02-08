import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_radius.dart';
import '../theme/app_spacing.dart';
import 'glass_surface.dart';

class PromptTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final int maxLines;
  final ValueChanged<String>? onChanged;

  const PromptTextField({
    Key? key,
    required this.controller,
    this.hintText = 'Describe your image...',
    this.maxLines = 4,
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      borderRadius: AppRadius.blg,
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        style: AppTextStyles.bodyLarge,
        onChanged: onChanged,
        cursorColor: AppColors.primary,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          hintStyle: AppTextStyles.bodyLarge.copyWith(color: AppColors.textTertiary),
          contentPadding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
