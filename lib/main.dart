import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/app.dart';
import 'data/services/local_storage_service.dart';
import 'data/services/mock_generation_service.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/history_repository.dart';
import 'features/splash/splash_controller.dart';
import 'features/onboarding/onboarding_controller.dart';
import 'features/home/home_controller.dart';
import 'features/history/history_controller.dart';
import 'features/settings/settings_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Core Services
  final prefs = await SharedPreferences.getInstance();
  final localStorage = LocalStorageService(prefs);
  final mockService = MockGenerationService();

  // 2. Initialize Repositories
  final userRepository = UserRepository(localStorage);
  final historyRepository = HistoryRepository(localStorage, mockService);

  runApp(
    MultiProvider(
      providers: [
        // Services & Repositories (if needed globally, or just pass to controllers)
        Provider<UserRepository>.value(value: userRepository),
        Provider<HistoryRepository>.value(value: historyRepository),

        // Controllers that might need global access or scoped at root
        ChangeNotifierProvider(create: (_) => SplashController(userRepository)),
        ChangeNotifierProvider(create: (_) => OnboardingController(userRepository)),
        ChangeNotifierProvider(create: (_) => HomeController(userRepository, historyRepository)),

        // Settings is often global
        ChangeNotifierProvider(create: (_) => SettingsController(userRepository)..loadSettings()),
      ],
      child: const VidnozApp(),
    ),
  );
}
