import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_shadows.dart';

class StyleTile extends StatelessWidget {
  final String label;
  final String imageUrl; // Or asset path
  final bool isSelected;
  final VoidCallback onTap;

  const StyleTile({
    Key? key,
    required this.label,
    required this.imageUrl,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: AppRadius.bmd,
                border: Border.all(
                  color: isSelected ? AppColors.accent : Colors.transparent, // "Blue/Cyan glowing border"
                  width: 3, // "Thick border"
                ),
                boxShadow: isSelected
                    ? [
                        AppShadows.accentGlow, // Neon glow
                      ]
                    : [],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10), // inner radius slightly less
                child: Container(
                  color: AppColors.surface, // Placeholder color
                  // In real app, use Image.network or asset
                  child: Center(
                    child: Icon(Icons.image, color: AppColors.textTertiary),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: AppTextStyles.label.copyWith(
              color: isSelected ? AppColors.accent : AppColors.textSecondary,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
