import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_gradients.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/glass_surface.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/secondary_button.dart';
import '../../../core/widgets/result_comparison_slider.dart';
import '../../../core/widgets/result_action_bar.dart';
import '../../../core/widgets/toast_bridge.dart';
import '../wizard_controller.dart';

class WizardResultScreen extends StatelessWidget {
  const WizardResultScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Expect controller as argument
    final controller = ModalRoute.of(context)!.settings.arguments as WizardController;

    return ChangeNotifierProvider.value(
      value: controller,
      child: const _ResultView(),
    );
  }
}

class _ResultView extends StatefulWidget {
  const _ResultView({Key? key}) : super(key: key);

  @override
  State<_ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<_ResultView> {
  bool _isSaved = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<WizardController>(
      builder: (context, controller, _) {
        final result = controller.resultItem;
        if (result == null) return const SizedBox.shrink(); // Should not happen

        return AppScaffold(
          appBar: AppTopBar(
            title: 'Result',
            showBack: false, // Don't allow back to preview, use Finish or Edit
            actions: [
              IconButton(
                icon: const Icon(Icons.close, color: Colors.white),
                onPressed: () => _finish(context),
              ),
            ],
          ),
          body: Column(
            children: [
              // Comparison Area
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: ResultComparisonSlider(
                      beforeImage: _buildBeforeImage(controller),
                      afterImage: _buildAfterImage(result.outputImagePath),
                    ),
                  ),
                ),
              ),

              // Actions
              GlassSurface(
                withBorder: false,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                padding: const EdgeInsets.all(24),
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      ResultActionBar(
                        onSave: () {
                          setState(() {
                            _isSaved = true;
                          });
                          // Instant Save rule: Visual feedback
                          ToastBridge.show(context, 'Saved successfully! ✓');
                        },
                        onShare: () => ToastBridge.show(context, 'Shared!'),
                        onFullscreen: () {
                          // TODO: Fullscreen implementation using InteractiveViewer in a dialog/new route
                          ToastBridge.show(context, 'Fullscreen mode');
                        },
                        isSaving: false,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton(
                              text: 'Re-Generate',
                              icon: Icons.refresh,
                              onPressed: () {
                                // Re-Generate Logic: Go back to Preview/Edit
                                Navigator.pop(context);
                              },
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: PrimaryButton(
                              text: 'Finish',
                              icon: _isSaved ? Icons.check : null,
                              onPressed: () => _finish(context),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  void _finish(BuildContext context) {
    // Return to Home (pop until root)
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  Widget _buildBeforeImage(WizardController controller) {
    if (controller.mode == WizardMode.imageToImage && controller.sourceImagePath != null) {
      // Use source image (mock)
       return Container(
        color: AppColors.primary,
        child: const Center(child: Icon(Icons.image, size: 48, color: Colors.white)),
      );
    }
    // T2I: specific placeholder concept
    return Container(
      color: AppColors.surface,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
             Icon(Icons.text_fields, size: 48, color: AppColors.textTertiary),
             SizedBox(height: 8),
             Text('Original Prompt', style: TextStyle(color: AppColors.textTertiary)),
          ],
        ),
      ),
    );
  }

  Widget _buildAfterImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(child: CircularProgressIndicator(color: AppColors.primary));
        },
      );
    }
    return Image.asset(path, fit: BoxFit.cover);
  }
}
