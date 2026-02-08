import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_gradients.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_scaffold.dart';
import '../../core/widgets/glass_surface.dart';
import '../../core/widgets/icon_action_button.dart';
import '../../core/widgets/confirm_action_sheet.dart';
import '../../core/widgets/toast_bridge.dart';
import '../../core/utils/date_formatters.dart';
import '../../data/models/generation_history_item.dart';
import '../../data/repositories/history_repository.dart';

class HistoryDetailScreen extends StatelessWidget {
  const HistoryDetailScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final item = ModalRoute.of(context)!.settings.arguments as GenerationHistoryItem;

    return AppScaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert, color: Colors.white),
            onPressed: () => _showOptions(context, item),
          ),
        ],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Full Screen Image with InteractiveViewer & Hero
          InteractiveViewer(
            minScale: 1.0,
            maxScale: 4.0,
            child: Center(
              child: Hero(
                tag: 'history_detail_${item.id}',
                child: _buildImage(item.outputImagePath),
              ),
            ),
          ),

          // Info Overlay at Bottom
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: GlassSurface(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
              padding: const EdgeInsets.all(24),
              withBorder: false,
              child: SafeArea(
                top: false,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            item.mode,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                          ),
                        ),
                        Text(
                          AppDateFormatters.format(item.createdAt),
                          style: AppTextStyles.bodySmall.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Prompt', style: AppTextStyles.label),
                    const SizedBox(height: 4),
                    Text(
                      item.prompt,
                      style: AppTextStyles.bodyLarge.copyWith(color: Colors.white),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (item.style != null) ...[
                      const SizedBox(height: 16),
                      Text('Style', style: AppTextStyles.label),
                      Text(item.style!, style: AppTextStyles.bodyMedium.copyWith(color: Colors.white)),
                    ],
                    const SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconActionButton(
                          icon: Icons.share,
                          onPressed: () => ToastBridge.show(context, 'Shared image!'),
                          size: 56,
                        ),
                        IconActionButton(
                          icon: Icons.download,
                          onPressed: () => ToastBridge.show(context, 'Saved to gallery!'),
                          size: 56,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith('http')) {
      return Image.network(
        path,
        fit: BoxFit.contain,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Center(
            child: CircularProgressIndicator(
              value: loadingProgress.expectedTotalBytes != null
                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                  : null,
              color: AppColors.primary,
            ),
          );
        },
        errorBuilder: (c, e, s) => Container(color: AppColors.surface, child: const Icon(Icons.broken_image)),
      );
    }
    return Image.asset(
      path,
      fit: BoxFit.contain,
      errorBuilder: (c, e, s) => Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: AppGradients.primary,
        ),
        child: const Center(
          child: Icon(Icons.image_not_supported, size: 64, color: Colors.white54),
        ),
      ),
    );
  }

  void _showOptions(BuildContext context, GenerationHistoryItem item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.delete, color: AppColors.error),
                title: const Text('Delete', style: TextStyle(color: AppColors.error)),
                onTap: () {
                  Navigator.pop(ctx);
                  ConfirmActionSheet.show(
                    context,
                    title: 'Delete Image',
                    message: 'This action cannot be undone.',
                    confirmText: 'Delete',
                    isDestructive: true,
                    onConfirm: () async {
                      await context.read<HistoryRepository>().deleteItem(item.id);
                      if (context.mounted) {
                        Navigator.pop(context); // Go back to list
                        ToastBridge.show(context, 'Image deleted');
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
