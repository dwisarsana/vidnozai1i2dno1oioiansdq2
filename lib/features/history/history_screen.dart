import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/widgets/app_top_bar.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/history_card.dart';
import '../../core/widgets/confirm_action_sheet.dart';
import '../../core/utils/date_formatters.dart';
import '../../data/repositories/history_repository.dart';
import 'history_controller.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => HistoryController(context.read<HistoryRepository>())..loadHistory(),
      child: const _HistoryView(),
    );
  }
}

class _HistoryView extends StatelessWidget {
  const _HistoryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: const AppTopBar(title: 'History', showBack: false),
      body: Consumer<HistoryController>(
        builder: (context, controller, child) {
          if (controller.items.isEmpty) {
            return EmptyState(
              icon: Icons.history_toggle_off,
              title: 'No History Yet',
              description: 'Create your first AI masterpiece!',
              action: ElevatedButton(
                onPressed: () => Navigator.of(context).pushNamed('/wizard/t2i'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Create Image'),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: controller.loadHistory,
            // Masonry Layout Rule
            child: MasonryGridView.count(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              itemCount: controller.items.length,
              itemBuilder: (context, index) {
                final item = controller.items[index];
                // Swipe to Delete Rule (Dismissible)
                return Dismissible(
                  key: Key(item.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  confirmDismiss: (direction) async {
                    // Show confirmation
                    bool confirm = false;
                    await ConfirmActionSheet.show(
                      context,
                      title: 'Delete History',
                      message: 'Are you sure you want to delete this item?',
                      isDestructive: true,
                      confirmText: 'Delete',
                      onConfirm: () {
                         confirm = true;
                         controller.deleteItem(item.id);
                      },
                    );
                    return confirm;
                  },
                  child: Hero( // Hero Transition Rule
                    tag: 'history_detail_${item.id}', // Unique tag for detail transition
                    child: HistoryCard(
                      imageUrl: item.outputImagePath,
                      prompt: item.prompt,
                      date: AppDateFormatters.formatShort(item.createdAt),
                      mode: item.mode,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/history/detail',
                          arguments: item,
                        ).then((_) => controller.loadHistory());
                      },
                      onDelete: () {
                        // Keep manual delete option too
                        ConfirmActionSheet.show(
                          context,
                          title: 'Delete History',
                          message: 'Are you sure you want to delete this item?',
                          isDestructive: true,
                          confirmText: 'Delete',
                          onConfirm: () => controller.deleteItem(item.id),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
