import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_radius.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_bottom_nav.dart';
import '../../core/widgets/glass_surface.dart';
import '../history/history_screen.dart';
import '../settings/settings_screen.dart';
import 'home_controller.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeController>(
      builder: (context, controller, _) {
        return AppScaffold(
          extendBody: true, // For glass bottom nav
          body: IndexedStack(
            index: controller.currentIndex,
            children: [
              _HomeContent(controller: controller),
              const HistoryScreen(),
              const SettingsScreen(),
            ],
          ),
          bottomNavigationBar: AppBottomNav(
            currentIndex: controller.currentIndex,
            onTap: controller.setIndex,
          ),
        );
      },
    );
  }
}

class _HomeContent extends StatelessWidget {
  final HomeController controller;

  const _HomeContent({Key? key, required this.controller}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 24, bottom: 120), // Padding for nav
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Greeting
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Hello,',
                    style: AppTextStyles.h2.copyWith(color: AppColors.textSecondary),
                  ),
                  Text(
                    controller.userName,
                    style: AppTextStyles.h1.copyWith(color: AppColors.textPrimary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Hero Block
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: AppGradients.heroOrb,
                  borderRadius: AppRadius.bxxl,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Decorative Orb or shine
                    Positioned(
                      top: -50,
                      right: -50,
                      child: Container(
                        width: 150,
                        height: 150,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'NEW',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.white),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Unleash Your\nCreativity',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),

            // CTA Cards
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text('Create Magic', style: AppTextStyles.h2),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: _buildCTACard(
                      context,
                      title: 'Text to Image',
                      icon: Icons.article_outlined,
                      color: AppColors.primary,
                      onTap: () => Navigator.pushNamed(context, '/wizard/t2i'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildCTACard(
                      context,
                      title: 'Image to Image',
                      icon: Icons.image_outlined,
                      color: AppColors.accent,
                      onTap: () => Navigator.pushNamed(context, '/wizard/i2i'),
                    ),
                  ),
                ],
              ),
            ),

            // Recent (Optional)
            if (controller.recentHistory.isNotEmpty) ...[
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Text('Recent', style: AppTextStyles.h2),
              ),
              const SizedBox(height: 16),
              // Horizontal list
              SizedBox(
                height: 120,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.recentHistory.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final item = controller.recentHistory[index];
                    return GestureDetector(
                      onTap: () {
                         Navigator.pushNamed(
                           context,
                           '/history/detail',
                           arguments: item,
                         );
                      },
                      child: ClipRRect(
                        borderRadius: AppRadius.blg,
                        child: Container(
                          width: 120,
                          color: AppColors.surface,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              Image.asset( // Mock fallback
                                item.outputImagePath,
                                fit: BoxFit.cover,
                                errorBuilder: (c,e,s) => Container(
                                  decoration: BoxDecoration(
                                    gradient: AppGradients.primary,
                                  ),
                                  child: const Icon(Icons.image, color: Colors.white54),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                left: 0,
                                right: 0,
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.bottomCenter,
                                      end: Alignment.topCenter,
                                      colors: [Colors.black87, Colors.transparent],
                                    ),
                                  ),
                                  child: Text(
                                    item.prompt,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(fontSize: 10, color: Colors.white),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildCTACard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: GlassSurface(
        height: 140,
        borderRadius: AppRadius.bxl,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color, size: 28),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.h3.copyWith(fontSize: 16),
                  ),
                ),
                const Icon(Icons.arrow_forward, size: 16, color: AppColors.textTertiary),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
