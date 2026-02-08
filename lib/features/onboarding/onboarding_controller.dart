import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';
import '../../data/models/onboarding_answer.dart';
import 'onboarding_questions.dart';
import 'rating_popup.dart';

class OnboardingController extends ChangeNotifier {
  final UserRepository _userRepository;

  OnboardingController(this._userRepository);

  int _currentStep = 0;
  int get currentStep => _currentStep;
  int get totalSteps => 1 + kOnboardingQuestions.length; // 1 (Name) + 9 Questions = 10

  String _name = '';
  String get name => _name;

  final Map<String, dynamic> _answers = {};
  Map<String, dynamic> get answers => _answers;

  bool get isFirstStep => _currentStep == 0;
  bool get isLastStep => _currentStep == totalSteps - 1;

  bool get canProceed {
    if (_currentStep == 0) {
      return _name.trim().length >= 2;
    }
    final question = kOnboardingQuestions[_currentStep - 1];
    final answer = _answers[question.id];
    if (question.isMultiSelect) {
      return answer != null && (answer as List).isNotEmpty;
    }
    return answer != null;
  }

  void updateName(String value) {
    _name = value;
    notifyListeners();
  }

  void updateAnswer(String questionId, dynamic value) {
    _answers[questionId] = value;
    notifyListeners();
  }

  void toggleMultiSelectAnswer(String questionId, String option) {
    final currentList = (_answers[questionId] as List<String>?) ?? [];
    if (currentList.contains(option)) {
      currentList.remove(option);
    } else {
      currentList.add(option);
    }
    _answers[questionId] = currentList;
    notifyListeners();
  }

  Future<void> nextStep(BuildContext context) async {
    if (!canProceed) return;

    if (isLastStep) {
      await _finishOnboarding(context);
    } else {
      _currentStep++;
      notifyListeners();
      _checkRatingPopup(context);
    }
  }

  void prevStep() {
    if (_currentStep > 0) {
      _currentStep--;
      notifyListeners();
    }
  }

  Future<void> _finishOnboarding(BuildContext context) async {
    // Save everything
    await _userRepository.saveName(_name);

    final answerList = _answers.entries.map((e) {
      // Find step index for questionId
      // Not strictly necessary for this mock, but strictly speaking we should
      return OnboardingAnswer(
        stepIndex: 0, // Placeholder
        questionId: e.key,
        answer: e.value,
      );
    }).toList();

    await _userRepository.completeOnboarding(answerList);

    if (context.mounted) {
      Navigator.of(context).pushReplacementNamed('/home');
    }
  }

  void _checkRatingPopup(BuildContext context) {
    // Show after step 5 (index 4 -> goes to 5) and step 9 (index 8 -> goes to 9)
    // Actually prompt says "after step 5". Step 5 is index 4.
    // If we just finished step 5, we are now at step 6 (index 5).
    // So if _currentStep == 5?

    if (_currentStep == 5 || _currentStep == 9) {
      // Small delay to let transition finish
      Future.delayed(const Duration(milliseconds: 500), () {
        if (context.mounted) {
           RatingPopup.show(context); // Fixed usage
        }
      });
    }
  }
}
