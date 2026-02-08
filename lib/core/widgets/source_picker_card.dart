import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import 'glass_surface.dart';

class SourcePickerCard extends StatelessWidget {
  final VoidCallback onPickGallery; // Now acting as general "Pick" callback if we unify
  final VoidCallback onPickCamera;
  final bool hasImage;
  final VoidCallback? onClear;
  final Widget? imagePreview;

  const SourcePickerCard({
    Key? key,
    required this.onPickGallery,
    required this.onPickCamera,
    this.hasImage = false,
    this.onClear,
    this.imagePreview,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (hasImage && imagePreview != null) {
      return Stack(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: AppRadius.blg,
              child: imagePreview!,
            ),
          ),
          Positioned(
            top: 8,
            right: 8,
            child: GestureDetector(
              onTap: onClear,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white, size: 20),
              ),
            ),
          ),
        ],
      );
    }

    return GestureDetector(
      onTap: onPickGallery, // Trigger the sheet
      child: AspectRatio(
        aspectRatio: 1.5,
        child: GlassSurface(
          borderRadius: AppRadius.blg,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.add_a_photo, size: 32, color: AppColors.primary),
              ),
              const SizedBox(height: 16),
              Text('Tap to Select Image', style: AppTextStyles.label),
            ],
          ),
        ),
      ),
    );
  }
}
