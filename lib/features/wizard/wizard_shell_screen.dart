import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../data/repositories/history_repository.dart';
import 'wizard_controller.dart';

class WizardShellScreen extends StatelessWidget {
  final Widget child;
  final WizardMode mode;

  const WizardShellScreen({
    Key? key,
    required this.child,
    required this.mode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => WizardController(context.read<HistoryRepository>())..init(mode),
      child: child,
    );
  }
}
