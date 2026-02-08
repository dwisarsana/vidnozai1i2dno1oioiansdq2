import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/glass_surface.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/secondary_button.dart';

class RatingPopup extends StatelessWidget {
  final VoidCallback onRate;
  final VoidCallback onLater;

  const RatingPopup({
    Key? key,
    required this.onRate,
    required this.onLater,
  }) : super(key: key);

  static Future<void> show(BuildContext context) {
    return showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const RatingPopup(
        onRate: _dummyRate,
        onLater: _dummyLater,
      ),
    );
  }

  static void _dummyRate() {} // Handled by caller usually via Navigator.pop
  static void _dummyLater() {}

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: GlassSurface(
          width: 300,
          padding: const EdgeInsets.all(24),
          borderRadius: BorderRadius.circular(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.star, size: 48, color: AppColors.warning),
              const SizedBox(height: 16),
              Text(
                'Enjoying Vidnoz AI?',
                style: AppTextStyles.h2,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                'We would love to hear your feedback!',
                style: AppTextStyles.bodyMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                text: 'Rate Now',
                onPressed: () {
                  Navigator.of(context).pop();
                  onRate();
                },
              ),
              const SizedBox(height: 12),
              SecondaryButton(
                text: 'Later',
                onPressed: () {
                  Navigator.of(context).pop();
                  onLater();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
