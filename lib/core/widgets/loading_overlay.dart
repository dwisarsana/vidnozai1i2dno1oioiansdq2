import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'dart:math';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';
import 'glass_surface.dart';
import 'secondary_button.dart';

class LoadingOverlay extends StatefulWidget {
  final bool isLoading;
  final Widget child;
  final String? message;
  final VoidCallback? onCancel; // Cancel rule

  const LoadingOverlay({
    Key? key,
    required this.isLoading,
    required this.child,
    this.message,
    this.onCancel,
  }) : super(key: key);

  @override
  State<LoadingOverlay> createState() => _LoadingOverlayState();
}

class _LoadingOverlayState extends State<LoadingOverlay> {
  String _randomFact = '';

  @override
  void didUpdateWidget(LoadingOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isLoading && !oldWidget.isLoading) {
      _setRandomFact();
    }
  }

  void _setRandomFact() {
    final facts = [
      'Did you know? AI can dream in electric sheep.',
      'Generative AI learns from billions of images.',
      'The first AI program was written in 1951.',
      'AI art is creating a new renaissance.',
      'Processing your creativity...',
    ];
    setState(() {
      _randomFact = facts[Random().nextInt(facts.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (widget.isLoading)
          Container(
            color: Colors.black.withOpacity(0.8), // Darker overlay
            child: Center(
              child: GlassSurface(
                width: 300,
                padding: const EdgeInsets.all(32),
                borderRadius: BorderRadius.circular(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Simulated Lottie with Icon and Shimmer
                    Shimmer.fromColors(
                      baseColor: AppColors.primary,
                      highlightColor: AppColors.accent,
                      child: const Icon(Icons.psychology, size: 64),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      widget.message ?? 'Generating...',
                      style: AppTextStyles.h2.copyWith(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      _randomFact,
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                    if (widget.onCancel != null) ...[
                      const SizedBox(height: 32),
                      SizedBox(
                        width: 120,
                        child: SecondaryButton(
                          text: 'Cancel',
                          onPressed: widget.onCancel,
                          isFullWidth: false,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
