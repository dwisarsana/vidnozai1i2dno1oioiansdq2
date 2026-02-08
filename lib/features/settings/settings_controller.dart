import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';

class SettingsController extends ChangeNotifier {
  final UserRepository _userRepository;

  SettingsController(this._userRepository);

  bool _isPro = false;
  bool get isPro => _isPro;

  String get appVersion => '1.0.0 (Build 1)';

  Future<void> loadSettings() async {
    final user = _userRepository.getCurrentUser();
    _isPro = user.isProDemo;
    notifyListeners();
  }

  Future<void> toggleProDemo(bool value) async {
    await _userRepository.setProDemo(value);
    _isPro = value;
    notifyListeners();
  }
}
