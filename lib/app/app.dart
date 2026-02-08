import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'routes.dart';

class VidnozApp extends StatelessWidget {
  const VidnozApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vidnoz AI',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme, // Ensure both are dark
      themeMode: ThemeMode.dark, // Force Dark Mode rule
      initialRoute: '/',
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
