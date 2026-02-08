import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/user_plan_card.dart';
import '../../core/widgets/settings_row.dart';
import '../../core/widgets/glass_surface.dart';
import '../../core/widgets/toast_bridge.dart';
import '../../data/repositories/user_repository.dart';
import 'settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => SettingsController(context.read<UserRepository>())..loadSettings(),
      child: const _SettingsView(),
    );
  }
}

class _SettingsView extends StatelessWidget {
  const _SettingsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const AppTopBar(title: 'Settings', showBack: false),
      body: Consumer<SettingsController>(
        builder: (context, controller, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UserPlanCard(
                  isPro: controller.isPro,
                  onUpgrade: () {
                    controller.toggleProDemo(true);
                    ToastBridge.show(context, 'Welcome to Premium Demo!');
                  },
                ),
                const SizedBox(height: 32),

                Text('Preferences', style: AppTextStyles.h3),
                const SizedBox(height: 16),
                GlassSurface(
                  borderRadius: BorderRadius.circular(16),
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      SettingsRow(
                        icon: Icons.workspace_premium,
                        title: 'Demo Pro User',
                        trailing: Switch(
                          value: controller.isPro,
                          onChanged: (v) {
                            controller.toggleProDemo(v);
                            ToastBridge.show(context, v ? 'Premium Activated' : 'Premium Deactivated');
                          },
                          activeColor: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                Text('Support & Legal', style: AppTextStyles.h3),
                const SizedBox(height: 16),
                GlassSurface(
                  borderRadius: BorderRadius.circular(16),
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      SettingsRow(
                        icon: Icons.mail_outline,
                        title: 'Support Email',
                        onTap: () => ToastBridge.show(context, 'support@vidnoz.com'),
                      ),
                      const Divider(height: 1, color: AppColors.border),
                      SettingsRow(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        onTap: () => ToastBridge.show(context, 'Opening Privacy Policy...'),
                      ),
                      const Divider(height: 1, color: AppColors.border),
                      SettingsRow(
                        icon: Icons.description_outlined,
                        title: 'Terms of Service',
                        onTap: () => ToastBridge.show(context, 'Opening Terms...'),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),
                Center(
                  child: Text(
                    'Version ${controller.appVersion}',
                    style: AppTextStyles.bodySmall.copyWith(color: AppColors.textTertiary),
                  ),
                ),
                const SizedBox(height: 100), // Bottom padding for nav
              ],
            ),
          );
        },
      ),
    );
  }
}
