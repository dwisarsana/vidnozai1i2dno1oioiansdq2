import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';

class SplashController extends ChangeNotifier {
  final UserRepository _userRepository;

  SplashController(this._userRepository);

  bool _isLoading = true;
  bool get isLoading => _isLoading;

  Future<String> init() async {
    // Artificial delay for splash animation (3 seconds per spec)
    await Future.delayed(const Duration(seconds: 3));

    final user = _userRepository.getCurrentUser();
    _isLoading = false;
    notifyListeners();

    return user.onboardingDone ? '/home' : '/onboarding';
  }
}
