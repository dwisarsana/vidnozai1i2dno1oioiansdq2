import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_radius.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/app_bottom_nav.dart';
import '../../core/widgets/glass_surface.dart';
import '../../core/widgets/gradient_text.dart';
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
              const _HomeContent(), // Separate widget for animation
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

class _HomeContent extends StatefulWidget {
  const _HomeContent({Key? key}) : super(key: key);

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    // Hero Animation rule: Slide Up + Fade In
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<HomeController>();
    return SingleChildScrollView(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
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

                // Hero Block with Gradient Text
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: AppGradients.heroOrb,
                      borderRadius: AppRadius.bxxl,
                      boxShadow: [
                        AppShadows.neonGlow.copyWith(blurRadius: 30, color: AppColors.primary.withOpacity(0.3)),
                      ],
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          top: -50,
                          right: -50,
                          child: Container(
                            width: 150,
                            height: 150,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(color: Colors.white.withOpacity(0.3), blurRadius: 40, spreadRadius: 10),
                              ],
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
                                  color: Colors.black45,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'NEW',
                                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.accent),
                                ),
                              ),
                              const SizedBox(height: 8),
                              // Gradient Text Rule
                              const GradientText(
                                'Unleash Your\nCreativity',
                                gradient: LinearGradient(
                                  colors: [Colors.white, AppColors.accent],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                style: TextStyle(
                                  fontFamily: 'SF Pro Display',
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  height: 1.1,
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
                          icon: Icons.article_outlined, // Ideally 3D asset
                          color: AppColors.primary,
                          onTap: () {
                            HapticFeedback.mediumImpact(); // Haptic Feedback Rule
                            Navigator.pushNamed(context, '/wizard/t2i');
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildCTACard(
                          context,
                          title: 'Image to Image',
                          icon: Icons.image_outlined, // Ideally 3D asset
                          color: AppColors.accent,
                          onTap: () {
                            HapticFeedback.mediumImpact(); // Haptic Feedback Rule
                            Navigator.pushNamed(context, '/wizard/i2i');
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                // Recent
                if (controller.recentHistory.isNotEmpty) ...[
                  const SizedBox(height: 32),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text('Recent', style: AppTextStyles.h2),
                  ),
                  const SizedBox(height: 16),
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
                          child: Hero( // Hero Transition Rule
                            tag: 'history_${item.id}',
                            child: ClipRRect(
                              borderRadius: AppRadius.blg,
                              child: Container(
                                width: 120,
                                color: AppColors.surface,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.asset(
                                      item.outputImagePath,
                                      fit: BoxFit.cover,
                                      errorBuilder: (c,e,s) => Container(
                                        color: AppColors.surfaceGlass,
                                        child: const Icon(Icons.broken_image, color: Colors.white24),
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
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ],
            ),
          ),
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
      child: Container(
        height: 140,
        decoration: BoxDecoration(
          borderRadius: AppRadius.bxl,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: GlassSurface(
          borderRadius: AppRadius.bxl,
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color.withOpacity(0.2), color.withOpacity(0.05)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  border: Border.all(color: color.withOpacity(0.3), width: 1),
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
      ),
    );
  }
}
