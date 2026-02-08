import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/widgets/app_scaffold.dart';
import '../../../core/widgets/app_top_bar.dart';
import '../../../core/widgets/glass_surface.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/prompt_text_field.dart';
import '../../../core/widgets/style_grid.dart';
import '../../../core/widgets/source_picker_card.dart';
import '../../../core/widgets/toast_bridge.dart';
import '../wizard_controller.dart';

class I2IInputScreen extends StatefulWidget {
  const I2IInputScreen({Key? key}) : super(key: key);

  @override
  State<I2IInputScreen> createState() => _I2IInputScreenState();
}

class _I2IInputScreenState extends State<I2IInputScreen> {
  final TextEditingController _promptController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final controller = context.read<WizardController>();
    _promptController.text = controller.prompt;
    _promptController.addListener(() {
      controller.setPrompt(_promptController.text);
    });
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WizardController>(
      builder: (context, controller, _) {
        return AppScaffold(
          appBar: const AppTopBar(title: 'Image to Image'),
          body: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Source Image', style: AppTextStyles.h3),
                      const SizedBox(height: 12),
                      SourcePickerCard(
                        hasImage: controller.sourceImagePath != null,
                        imagePreview: controller.sourceImagePath != null
                            ? _buildMockPreview(controller.sourceImagePath!)
                            : null,
                        onPickGallery: () {
                          controller.setSourceImage('mock_gallery_image');
                          ToastBridge.show(context, 'Image selected from Gallery');
                        },
                        onPickCamera: () {
                          controller.setSourceImage('mock_camera_image');
                          ToastBridge.show(context, 'Photo taken');
                        },
                        onClear: controller.clearSourceImage,
                      ),

                      const SizedBox(height: 32),
                      Text('Enter Prompt', style: AppTextStyles.h3),
                      const SizedBox(height: 12),
                      PromptTextField(
                        controller: _promptController,
                        hintText: 'Describe how to modify the image...',
                      ),

                      const SizedBox(height: 32),
                      Text('Choose Style (Optional)', style: AppTextStyles.h3),
                      const SizedBox(height: 12),
                      StyleGrid(
                        styles: const [
                          'Cartoon', 'Realistic', 'Cyberpunk',
                          'Oil Painting', 'Sketch', '3D Render'
                        ],
                        selectedStyle: controller.style,
                        onSelect: controller.setStyle,
                      ),
                      const SizedBox(height: 100),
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
                  child: PrimaryButton(
                    text: 'Next',
                    onPressed: controller.canProceedToPreview
                        ? () => Navigator.pushNamed(
                              context,
                              '/wizard/preview',
                              arguments: controller,
                            )
                        : null,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMockPreview(String path) {
    // Return a colorful container to represent the image
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primary, AppColors.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.image, color: Colors.white, size: 48),
      ),
    );
  }
}
