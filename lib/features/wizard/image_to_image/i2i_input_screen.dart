import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'dart:math';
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

  void _surpriseMe() {
    final prompts = [
      'Turn into a watercolor painting',
      'Make it look like a 3D Pixar character',
      'Apply a cyberpunk neon filter',
      'Convert to black and white sketch',
      'Add a magical glowing aura',
    ];
    final random = Random();
    _promptController.text = prompts[random.nextInt(prompts.length)];
  }

  void _showSourcePicker(BuildContext context, WizardController controller) {
    showCupertinoModalPopup(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: const Text('Select Image Source'),
        actions: <CupertinoActionSheetAction>[
          CupertinoActionSheetAction(
            child: const Text('Photo Library'),
            onPressed: () {
              Navigator.pop(context);
              controller.setSourceImage('mock_gallery_image');
              ToastBridge.show(context, 'Image selected from Gallery');
            },
          ),
          CupertinoActionSheetAction(
            child: const Text('Camera'),
            onPressed: () {
              Navigator.pop(context);
              controller.setSourceImage('mock_camera_image');
              ToastBridge.show(context, 'Photo taken');
            },
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WizardController>(
      builder: (context, controller, _) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: AppScaffold(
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
                          onPickGallery: () => _showSourcePicker(context, controller),
                          onPickCamera: () => _showSourcePicker(context, controller),
                          onClear: controller.clearSourceImage,
                        ),

                        const SizedBox(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Enter Prompt', style: AppTextStyles.h3),
                            TextButton.icon(
                              onPressed: _surpriseMe,
                              icon: const Icon(Icons.auto_awesome, size: 16, color: AppColors.accent),
                              label: const Text('Surprise Me', style: TextStyle(color: AppColors.accent, fontSize: 12)),
                              style: TextButton.styleFrom(
                                padding: EdgeInsets.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                            ),
                          ],
                        ),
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
          ),
        );
      },
    );
  }

  Widget _buildMockPreview(String path) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.accent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Center(
          child: Icon(Icons.image, color: Colors.white, size: 48),
        ),
      ),
    );
  }
}
