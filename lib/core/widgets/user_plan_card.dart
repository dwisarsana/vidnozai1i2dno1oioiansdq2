import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_gradients.dart';
import '../theme/app_radius.dart';
import '../theme/app_text_styles.dart';

class UserPlanCard extends StatelessWidget {
  final bool isPro;
  final VoidCallback onUpgrade;

  const UserPlanCard({
    Key? key,
    required this.isPro,
    required this.onUpgrade,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: isPro ? AppGradients.heroOrb : AppGradients.glass,
        borderRadius: AppRadius.bxl,
      ),
      padding: const EdgeInsets.all(24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isPro ? 'Premium Plan' : 'Free Plan',
                style: AppTextStyles.h2.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 8),
              Text(
                isPro ? 'Pro User' : 'Limited features',
                style: AppTextStyles.bodyMedium.copyWith(color: Colors.white70),
              ),
            ],
          ),
          if (!isPro)
            ElevatedButton(
              onPressed: onUpgrade,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: AppColors.primary,
                shape: const StadiumBorder(),
              ),
              child: const Text('Upgrade'),
            ),
        ],
      ),
    );
  }
}
