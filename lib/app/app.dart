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
      initialRoute: '/',
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
