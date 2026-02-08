import 'package:flutter/material.dart';
import '../theme/app_text_styles.dart';
import '../theme/app_colors.dart';
import 'glass_surface.dart';

class AppTopBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  final bool showBack;
  final VoidCallback? onBack;

  const AppTopBar({
    Key? key,
    required this.title,
    this.actions,
    this.showBack = true,
    this.onBack,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      automaticallyImplyLeading: false,
      title: Text(title, style: AppTextStyles.h3),
      leading: showBack
          ? Padding(
              padding: const EdgeInsets.all(8.0),
              child: GlassSurface(
                padding: EdgeInsets.zero,
                borderRadius: BorderRadius.circular(20),
                onTap: onBack ?? () => Navigator.of(context).pop(),
                child: const Center(
                  child: Icon(Icons.arrow_back_ios_new, size: 18, color: AppColors.textPrimary),
                ),
              ),
            )
          : null,
      actions: actions,
      flexibleSpace: GlassSurface(
        withBorder: false,
        borderRadius: BorderRadius.zero,
        child: Container(color: Colors.transparent),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
