import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'progress_bar.dart';

class StepProgressHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String? title;

  const StepProgressHeader({
    Key? key,
    required this.currentStep,
    required this.totalSteps,
    this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title ?? 'Step $currentStep of $totalSteps',
              style: AppTextStyles.label.copyWith(color: AppColors.primary),
            ),
            Text(
              '${((currentStep / totalSteps) * 100).toInt()}%',
              style: AppTextStyles.label,
            ),
          ],
        ),
        const SizedBox(height: 8),
        ProgressBar(progress: currentStep / totalSteps),
      ],
    );
  }
}
