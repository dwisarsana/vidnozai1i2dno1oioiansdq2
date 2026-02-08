import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/glass_surface.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../core/widgets/preview_summary_card.dart';
import '../../../core/widgets/loading_overlay.dart';
import '../wizard_controller.dart';

class WizardPreviewScreen extends StatelessWidget {
  const WizardPreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Expect controller as argument
    final controller = ModalRoute.of(context)!.settings.arguments as WizardController;

    return ChangeNotifierProvider.value(
      value: controller,
      child: const _PreviewView(),
    );
  }
}

class _PreviewView extends StatelessWidget {
  const _PreviewView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<WizardController>(
      builder: (context, controller, _) {
        return LoadingOverlay(
          isLoading: controller.isGenerating,
          message: 'Creating Magic...',
          onCancel: () {
            // Cancel Logic
            // In a real app, cancel the Future/Stream.
            // Here, we can just pop context if it were a dialog, but it's an overlay.
            // We need a way to tell controller to stop or ignore result.
            // For now, simple mock:
            // controller.cancelGeneration(); // Not implemented in controller yet.
            // Just pop back to edit?
            // Navigator.pop(context); // This would pop the screen.
            // Let's assume we can just wait it out or force state change.
            // But UI requires Cancel button.
            // Let's just print for now as mock service doesn't support cancellation token.
            debugPrint('Cancelled');
            Navigator.pop(context); // Go back to edit
          },
          child: AppScaffold(
            appBar: const AppTopBar(title: 'Preview'),
            body: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Summary', style: AppTextStyles.h2),
                        const SizedBox(height: 16),
                        PreviewSummaryCard(
                          mode: controller.mode == WizardMode.textToImage ? 'Text to Image' : 'Image to Image',
                          prompt: controller.prompt,
                          style: controller.style,
                          sourceImage: controller.sourceImagePath != null
                              ? _buildSourceThumbnail(controller.sourceImagePath!)
                              : null,
                        ),
                        const SizedBox(height: 32),
                        const Text(
                          'Ready to generate? This will use 1 credit.',
                          style: TextStyle(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
                GlassSurface(
                  withBorder: false,
                  borderRadius: BorderRadius.zero,
                  padding: const EdgeInsets.all(24),
                  child: SafeArea(
                    top: false,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        PrimaryButton(
                          text: 'Generate',
                          // Prevent Double Tap rule: handled by isGenerating check
                          onPressed: controller.isGenerating
                              ? null
                              : () => _handleGenerate(context, controller),
                        ),
                        const SizedBox(height: 12),
                        SecondaryButton(
                          text: 'Edit',
                          onPressed: () => Navigator.pop(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildSourceThumbnail(String path) {
    // Mock
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: AppColors.primary,
      child: const Icon(Icons.image, color: Colors.white),
    );
  }

  Future<void> _handleGenerate(BuildContext context, WizardController controller) async {
    await controller.generate();
    if (context.mounted && controller.resultItem != null) {
      Navigator.pushReplacementNamed(
        context,
        '/wizard/result',
        arguments: controller, // Pass controller again to Result
      );
    }
  }
}
