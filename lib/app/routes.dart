import 'package:flutter/material.dart';
import '../core/utils/transitions.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/home/home_screen.dart';
import '../features/history/history_detail_screen.dart';
import '../features/wizard/text_to_image/t2i_input_screen.dart';
import '../features/wizard/image_to_image/i2i_input_screen.dart';
import '../features/wizard/wizard_shell_screen.dart';
import '../features/wizard/wizard_controller.dart';
import '../features/wizard/preview/wizard_preview_screen.dart';
import '../features/wizard/result/wizard_result_screen.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case '/onboarding':
        return AppTransitions.fadeThrough(const OnboardingScreen());

      case '/home':
        return AppTransitions.fadeThrough(const HomeScreen());

      case '/history/detail':
        return MaterialPageRoute(
          builder: (_) => const HistoryDetailScreen(),
          settings: settings,
        );

      case '/wizard/t2i':
        return MaterialPageRoute(
          builder: (_) => const WizardShellScreen(
            mode: WizardMode.textToImage,
            child: T2IInputScreen(),
          ),
        );

      case '/wizard/i2i':
        return MaterialPageRoute(
          builder: (_) => const WizardShellScreen(
            mode: WizardMode.imageToImage,
            child: I2IInputScreen(),
          ),
        );

      case '/wizard/preview':
        // WizardController passed in arguments
        return MaterialPageRoute(
          builder: (_) => const WizardPreviewScreen(),
          settings: settings,
        );

      case '/wizard/result':
        return MaterialPageRoute(
          builder: (_) => const WizardResultScreen(),
          settings: settings,
        );

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}
