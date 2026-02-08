import '../models/user_profile.dart';
import '../models/onboarding_answer.dart';
import '../services/local_storage_service.dart';

class UserRepository {
  final LocalStorageService _localStorage;

  UserRepository(this._localStorage);

  UserProfile getCurrentUser() {
    return _localStorage.getUserProfile();
  }

  Future<void> saveName(String name) async {
    await _localStorage.setUserName(name);
  }

  Future<void> completeOnboarding(List<OnboardingAnswer> answers) async {
    await _localStorage.saveOnboardingAnswers(answers);
    await _localStorage.setOnboardingDone(true);
  }

  Future<void> setProDemo(bool value) async {
    await _localStorage.setProUserDemo(value);
  }
}
