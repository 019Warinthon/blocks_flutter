import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// Badge variants matching the blocks.so design system
enum BlocksBadgeVariant {
  default_,
  secondary,
  outline,
  destructive,
  success,
  warning,
  info,
}

/// A small label/chip component for status indicators, tags, and counts.
///
/// ```dart
/// BlocksBadge(label: 'New')
/// BlocksBadge(label: 'Error', variant: BlocksBadgeVariant.destructive)
/// BlocksBadge(label: 'Active', variant: BlocksBadgeVariant.success)
/// ```
class BlocksBadge extends StatelessWidget {
  const BlocksBadge({
    super.key,
    required this.label,
    this.variant = BlocksBadgeVariant.default_,
    this.leading,
  });

  final String label;
  final BlocksBadgeVariant variant;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final (bg, fg, border) = _resolveColors(isDark);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppColors.radiusFull),
        border: Border.all(color: border ?? bg, width: border != null ? 1 : 0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[
            SizedBox(width: 12, height: 12, child: leading),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: fg,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  (Color bg, Color fg, Color? border) _resolveColors(bool isDark) {
    return switch (variant) {
      BlocksBadgeVariant.default_ => (
          isDark ? AppColors.primaryDark : AppColors.primaryLight,
          isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight,
          null,
        ),
      BlocksBadgeVariant.secondary => (
          isDark ? AppColors.secondaryDark : AppColors.secondaryLight,
          isDark ? AppColors.secondaryForegroundDark : AppColors.secondaryForegroundLight,
          null,
        ),
      BlocksBadgeVariant.outline => (
          Colors.transparent,
          isDark ? AppColors.foregroundDark : AppColors.foregroundLight,
          isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      BlocksBadgeVariant.destructive => (
          AppColors.destructiveLight.withValues(alpha: 0.12),
          AppColors.destructiveLight,
          null,
        ),
      BlocksBadgeVariant.success => (
          AppColors.successBackground,
          AppColors.successForeground,
          null,
        ),
      BlocksBadgeVariant.warning => (
          AppColors.warningBackground,
          AppColors.warningForeground,
          null,
        ),
      BlocksBadgeVariant.info => (
          AppColors.infoBackground,
          AppColors.infoForeground,
          null,
        ),
    };
  }
}

/// A numeric count badge, typically used for unread notifications.
///
/// ```dart
/// BlocksCountBadge(count: 3)
/// ```
class BlocksCountBadge extends StatelessWidget {
  const BlocksCountBadge({super.key, required this.count, this.max = 99});

  final int count;
  final int max;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final fg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final label = count > max ? '$max+' : '$count';

    return Container(
      constraints: const BoxConstraints(minWidth: 20, minHeight: 20),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
      child: Center(
        child: Text(label, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w700, color: fg)),
      ),
    );
  }
}
