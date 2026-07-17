import 'package:flutter/material.dart';
import 'package:blocks_flutter/blocks_flutter.dart';

/// Generic screen that lists all blocks in a category.
/// Each item shows the block's name and tapping opens a full-screen preview.
class CategoryScreen extends StatelessWidget {
  final String title;
  final List<BlockEntry> blocks;

  const CategoryScreen({
    super.key,
    required this.title,
    required this.blocks,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Text(title, style: AppTextStyles.h4(color: fg)),
        iconTheme: IconThemeData(color: fg),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: border, height: 1),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: blocks.length,
        separatorBuilder: (_, _) => const SizedBox(height: 8),
        itemBuilder: (context, i) {
          final block = blocks[i];
          return GestureDetector(
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => _BlockPreviewScreen(
                  title: block.name,
                  isPage: block.isPage,
                  child: block.builder(context),
                ),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: card,
                borderRadius: BorderRadius.circular(AppColors.radiusLg),
                border: Border.all(color: border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(block.name, style: AppTextStyles.label(color: fg)),
                        if (block.description != null) ...[
                          const SizedBox(height: 2),
                          Text(block.description!, style: AppTextStyles.caption(color: muted)),
                        ],
                      ],
                    ),
                  ),
                  Icon(Icons.arrow_forward_ios, size: 14, color: muted),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Full-screen wrapper to preview a single block
class _BlockPreviewScreen extends StatelessWidget {
  final String title;
  final Widget child;
  final bool isPage;

  const _BlockPreviewScreen({
    required this.title,
    required this.child,
    required this.isPage,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        title: Text(title, style: AppTextStyles.h4(color: fg)),
        iconTheme: IconThemeData(color: fg),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: border, height: 1),
        ),
      ),
      body: isPage
          ? child
          : SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Center(
                child: child,
              ),
            ),
    );
  }
}

/// Represents a single block entry in the category list
class BlockEntry {
  final String name;
  final String? description;
  final bool isPage;
  final Widget Function(BuildContext context) builder;

  const BlockEntry({
    required this.name,
    this.description,
    this.isPage = false,
    required this.builder,
  });
}
