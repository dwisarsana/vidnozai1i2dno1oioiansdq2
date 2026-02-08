import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import 'glass_surface.dart';

class PreviewSummaryCard extends StatelessWidget {
  final String mode; // T2I or I2I
  final String prompt;
  final String? style;
  final Widget? sourceImage; // For I2I

  const PreviewSummaryCard({
    Key? key,
    required this.mode,
    required this.prompt,
    this.style,
    this.sourceImage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      padding: const EdgeInsets.all(16),
      borderRadius: AppRadius.blg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildRow('Mode', mode),
          const Divider(color: AppColors.border, height: 24),
          if (sourceImage != null) ...[
            Text('Source Image', style: AppTextStyles.label),
            const SizedBox(height: 8),
            SizedBox(
              height: 100,
              width: 100,
              child: ClipRRect(
                borderRadius: AppRadius.bmd,
                child: sourceImage!,
              ),
            ),
            const Divider(color: AppColors.border, height: 24),
          ],
          Text('Prompt', style: AppTextStyles.label),
          const SizedBox(height: 8),
          Text(prompt, style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textPrimary)),
          if (style != null) ...[
            const Divider(color: AppColors.border, height: 24),
            _buildRow('Style', style!),
          ],
        ],
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: AppTextStyles.label),
        Text(value, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
      ],
    );
  }
}
