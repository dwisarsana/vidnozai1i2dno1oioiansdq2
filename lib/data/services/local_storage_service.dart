import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import '../models/onboarding_answer.dart';
import '../models/generation_history_item.dart';

class LocalStorageService {
  static const String _kOnboardingDone = 'onboarding_done';
  static const String _kUserName = 'user_name';
  static const String _kOnboardingAnswers = 'onboarding_answers_json';
  static const String _kIsProUserDemo = 'is_pro_user_demo';
  static const String _kGenerationHistory = 'generation_history_json';
  static const String _kLastSelectedStyle = 'last_selected_style';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // User Profile
  Future<void> saveUserProfile(UserProfile profile) async {
    await _prefs.setString(_kUserName, profile.name);
    await _prefs.setBool(_kIsProUserDemo, profile.isProDemo);
    await _prefs.setBool(_kOnboardingDone, profile.onboardingDone);
  }

  UserProfile getUserProfile() {
    final name = _prefs.getString(_kUserName) ?? '';
    final isPro = _prefs.getBool(_kIsProUserDemo) ?? false;
    final done = _prefs.getBool(_kOnboardingDone) ?? false;
    return UserProfile(name: name, isProDemo: isPro, onboardingDone: done);
  }

  // Specific setters
  Future<void> setOnboardingDone(bool value) async => await _prefs.setBool(_kOnboardingDone, value);
  Future<void> setUserName(String name) async => await _prefs.setString(_kUserName, name);
  Future<void> setProUserDemo(bool value) async => await _prefs.setBool(_kIsProUserDemo, value);

  // Onboarding Answers
  Future<void> saveOnboardingAnswers(List<OnboardingAnswer> answers) async {
    final jsonList = answers.map((a) => a.toJson()).toList();
    await _prefs.setString(_kOnboardingAnswers, json.encode(jsonList));
  }

  List<OnboardingAnswer> getOnboardingAnswers() {
    final String? jsonString = _prefs.getString(_kOnboardingAnswers);
    if (jsonString == null) return [];
    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((j) => OnboardingAnswer.fromJson(j)).toList();
    } catch (e) {
      return [];
    }
  }

  // History
  Future<void> saveHistory(List<GenerationHistoryItem> history) async {
    final jsonList = history.map((h) => h.toJson()).toList();
    await _prefs.setString(_kGenerationHistory, json.encode(jsonList));
  }

  List<GenerationHistoryItem> getHistory() {
    final String? jsonString = _prefs.getString(_kGenerationHistory);
    if (jsonString == null) return [];
    try {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((j) => GenerationHistoryItem.fromJson(j)).toList();
    } catch (e) {
      return [];
    }
  }

  // Last Style
  Future<void> saveLastStyle(String style) async => await _prefs.setString(_kLastSelectedStyle, style);
  String? getLastStyle() => _prefs.getString(_kLastSelectedStyle);
}
