import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/providers/theme_provider.dart';
import 'package:blocks_flutter/blocks_flutter.dart';

/// Home screen — shows all 11 block categories
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const _categories = [
    _Category(
      path: '/dialogs',
      title: 'Dialogs',
      count: 12,
      icon: Icons.chat_bubble_outline,
    ),
    _Category(
      path: '/login',
      title: 'Login & Signup',
      count: 9,
      icon: Icons.lock_outline,
    ),
    _Category(
      path: '/stats',
      title: 'Stats',
      count: 15,
      icon: Icons.bar_chart,
    ),
    _Category(
      path: '/onboarding',
      title: 'Onboarding',
      count: 7,
      icon: Icons.rocket_launch_outlined,
    ),
    _Category(
      path: '/forms',
      title: 'Form Layout',
      count: 5,
      icon: Icons.list_alt_outlined,
    ),
    _Category(
      path: '/file-upload',
      title: 'File Upload',
      count: 6,
      icon: Icons.upload_file_outlined,
    ),
    _Category(
      path: '/tables',
      title: 'Tables',
      count: 5,
      icon: Icons.table_chart_outlined,
    ),
    _Category(
      path: '/ai',
      title: 'AI Chat',
      count: 5,
      icon: Icons.auto_awesome_outlined,
    ),
    _Category(
      path: '/sidebar',
      title: 'Sidebar',
      count: 6,
      icon: Icons.view_sidebar_outlined,
    ),
    _Category(
      path: '/grid-list',
      title: 'Grid List',
      count: 3,
      icon: Icons.grid_view_outlined,
    ),
    _Category(
      path: '/command-menu',
      title: 'Command Menu',
      count: 3,
      icon: Icons.terminal_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark
        ? AppColors.mutedForegroundDark
        : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;
    final totalBlocks =
        _categories.fold(0, (sum, c) => sum + c.count);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: fg,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(
                Icons.grid_view,
                size: 16,
                color: isDark
                    ? AppColors.backgroundDark
                    : AppColors.backgroundLight,
              ),
            ),
            const SizedBox(width: 8),
            Text('Blocks Flutter', style: AppTextStyles.h4(color: fg)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: Icon(
              isDark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
              color: muted,
            ),
            tooltip: 'Toggle theme',
          ),
          const SizedBox(width: 8),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: border, height: 1),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text('UI Components', style: AppTextStyles.h2(color: fg)),
            const SizedBox(height: 4),
            Text(
              '$totalBlocks blocks · ${_categories.length} categories',
              style: AppTextStyles.bodySmall(color: muted),
            ),
            const SizedBox(height: 24),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.5,
              ),
              itemCount: _categories.length,
              itemBuilder: (context, i) {
                final cat = _categories[i];
                return _CategoryCard(
                  category: cat,
                  card: card,
                  fg: fg,
                  muted: muted,
                  border: border,
                  onTap: () => context.push(cat.path),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final _Category category;
  final Color card, fg, muted, border;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.card,
    required this.fg,
    required this.muted,
    required this.border,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: card,
          borderRadius: BorderRadius.circular(AppColors.radiusLg),
          border: Border.all(color: border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(category.icon, color: fg, size: 20),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(category.title,
                    style: AppTextStyles.labelLarge(color: fg)),
                Text('${category.count} blocks',
                    style: AppTextStyles.caption(color: muted)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Category {
  final String path, title;
  final int count;
  final IconData icon;

  const _Category({
    required this.path,
    required this.title,
    required this.count,
    required this.icon,
  });
}
