import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_surface.dart';
import '../../core/widgets/primary_button.dart';
import '../../core/widgets/secondary_button.dart';
import '../../core/widgets/step_progress_header.dart';
import '../../core/widgets/name_input_field.dart';
import 'onboarding_controller.dart';
import 'onboarding_questions.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late PageController _pageController;
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _nameController = TextEditingController();

    // Listen to controller to sync page view if needed (e.g. from back button)
    final controller = context.read<OnboardingController>();
    _nameController.addListener(() {
      controller.updateName(_nameController.text);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Consumer to rebuild on state change
    return Consumer<OnboardingController>(
      builder: (context, controller, child) {

        // Sync PageController with currentStep
        // Use post frame callback to avoid build conflicts or just animate if different
        if (_pageController.hasClients && _pageController.page?.round() != controller.currentStep) {
           _pageController.animateToPage(
             controller.currentStep,
             duration: const Duration(milliseconds: 300),
             curve: Curves.easeInOut,
           );
        }

        return AppScaffold(
          body: Container(
            decoration: const BoxDecoration(
              gradient: AppGradients.primary, // Or dark fade
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    child: StepProgressHeader(
                      currentStep: controller.currentStep + 1,
                      totalSteps: controller.totalSteps,
                    ),
                  ),

                  // Content
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      physics: const NeverScrollableScrollPhysics(), // Disable swipe
                      itemCount: controller.totalSteps,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return _buildNameStep(controller);
                        } else {
                          // Questions
                          final question = kOnboardingQuestions[index - 1];
                          return _buildQuestionStep(controller, question);
                        }
                      },
                    ),
                  ),

                  // Footer Actions
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Row(
                      children: [
                        if (controller.currentStep > 0)
                          Padding(
                            padding: const EdgeInsets.only(right: 16),
                            child: SizedBox(
                              width: 56,
                              child: SecondaryButton(
                                text: '',
                                icon: Icons.arrow_back,
                                onPressed: controller.prevStep,
                                isFullWidth: false,
                              ),
                            ),
                          ),
                        Expanded(
                          child: PrimaryButton(
                            text: controller.isLastStep ? 'Get Started' : 'Next',
                            onPressed: controller.canProceed
                                ? () => controller.nextStep(context)
                                : null,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildNameStep(OnboardingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Welcome to Vidnoz AI',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            'Let\'s start with your name',
            style: TextStyle(fontSize: 16, color: Colors.white70),
          ),
          const SizedBox(height: 32),
          NameInputField(
            controller: _nameController,
            hintText: 'Your Name',
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionStep(OnboardingController controller, OnboardingQuestion question) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const SizedBox(height: 24),
          GlassSurface(
            borderRadius: BorderRadius.circular(24),
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Text(
                  question.text,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                  textAlign: TextAlign.center,
                ),
                if (question.isMultiSelect)
                  const Padding(
                    padding: EdgeInsets.only(top: 8),
                    child: Text(
                      'Select all that apply',
                      style: TextStyle(fontSize: 12, color: Colors.white54),
                    ),
                  ),
                const SizedBox(height: 24),
                ...question.options.map((option) {
                  final isSelected = _isOptionSelected(controller, question, option);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _buildOptionTile(
                      label: option,
                      isSelected: isSelected,
                      onTap: () {
                         if (question.isMultiSelect) {
                           controller.toggleMultiSelectAnswer(question.id, option);
                         } else {
                           controller.updateAnswer(question.id, option);
                         }
                      },
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  bool _isOptionSelected(OnboardingController controller, OnboardingQuestion question, String option) {
    final answer = controller.answers[question.id];
    if (answer == null) return false;
    if (question.isMultiSelect) {
      return (answer as List).contains(option);
    }
    return answer == option;
  }

  Widget _buildOptionTile({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.white.withOpacity(0.1),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (isSelected)
              const Icon(Icons.check, color: Colors.white, size: 20),
          ],
        ),
      ),
    );
  }
}
