import 'package:flutter/material.dart';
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
import '../wizard_controller.dart';

class T2IInputScreen extends StatefulWidget {
  const T2IInputScreen({Key? key}) : super(key: key);

  @override
  State<T2IInputScreen> createState() => _T2IInputScreenState();
}

class _T2IInputScreenState extends State<T2IInputScreen> {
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
      'A futuristic city made of crystal at sunset',
      'Cyberpunk samurai in neon rain',
      'Cute astronaut cat floating in space',
      'Steampunk mechanical dragon',
      'Minimalist landscape of Mars',
    ];
    final random = Random();
    final newPrompt = prompts[random.nextInt(prompts.length)];
    _promptController.text = newPrompt;
    // Controller listener will update state
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<WizardController>(
      builder: (context, controller, _) {
        return GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: AppScaffold(
            appBar: const AppTopBar(title: 'Text to Image'),
            body: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                          hintText: 'A futuristic city with flying cars at sunset...',
                        ),
                        const SizedBox(height: 32),
                        Text('Choose Style (Optional)', style: AppTextStyles.h3),
                        const SizedBox(height: 12),
                        StyleGrid(
                          styles: const [
                            'Realistic', 'Anime', 'Cyberpunk',
                            'Oil Painting', '3D Render', 'Sketch'
                          ],
                          selectedStyle: controller.style,
                          onSelect: controller.setStyle,
                        ),
                        const SizedBox(height: 100), // Bottom padding
                      ],
                    ),
                  ),
                ),
                GlassSurface(
                  withBorder: false,
                  borderRadius: BorderRadius.zero, // Rectangular bar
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
}
