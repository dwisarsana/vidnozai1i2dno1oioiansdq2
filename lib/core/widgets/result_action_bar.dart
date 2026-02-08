import 'package:flutter/material.dart';
import 'icon_action_button.dart';
import 'primary_button.dart';

class ResultActionBar extends StatelessWidget {
  final VoidCallback onSave;
  final VoidCallback onShare;
  final VoidCallback onFullscreen;
  final bool isSaving;

  const ResultActionBar({
    Key? key,
    required this.onSave,
    required this.onShare,
    required this.onFullscreen,
    this.isSaving = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconActionButton(
          icon: Icons.fullscreen,
          onPressed: onFullscreen,
          size: 56,
        ),
        const SizedBox(width: 16),
        Expanded(
          child: PrimaryButton(
            text: 'Save',
            icon: Icons.download,
            onPressed: onSave,
            isLoading: isSaving,
          ),
        ),
        const SizedBox(width: 16),
        IconActionButton(
          icon: Icons.share,
          onPressed: onShare,
          size: 56,
        ),
      ],
    );
  }
}
