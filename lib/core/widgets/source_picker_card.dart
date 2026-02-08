import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import 'glass_surface.dart';

class SourcePickerCard extends StatelessWidget {
  final VoidCallback onPickGallery;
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

    return AspectRatio(
      aspectRatio: 1.5,
      child: GlassSurface(
        borderRadius: AppRadius.blg,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.add_photo_alternate_outlined,
                size: 48, color: AppColors.textSecondary),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildOption(
                  icon: Icons.image,
                  label: 'Gallery',
                  onTap: onPickGallery,
                ),
                Container(
                  width: 1,
                  height: 24,
                  color: AppColors.border,
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                ),
                _buildOption(
                  icon: Icons.camera_alt,
                  label: 'Camera',
                  onTap: onPickCamera,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 28),
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.label),
        ],
      ),
    );
  }
}
