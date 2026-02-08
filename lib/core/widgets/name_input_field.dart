import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_radius.dart';
import 'glass_surface.dart';

class NameInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final ValueChanged<String>? onChanged;

  const NameInputField({
    Key? key,
    required this.controller,
    this.hintText = 'Enter your name',
    this.onChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      borderRadius: AppRadius.bxl,
      height: 56,
      child: Center(
        child: TextField(
          controller: controller,
          style: AppTextStyles.h3,
          textAlign: TextAlign.center,
          onChanged: onChanged,
          cursorColor: AppColors.primary,
          decoration: InputDecoration(
            border: InputBorder.none,
            hintText: hintText,
            hintStyle: AppTextStyles.h3.copyWith(color: AppColors.textTertiary),
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }
}
