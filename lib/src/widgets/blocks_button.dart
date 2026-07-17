import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// Variants for [BlocksButton]
enum BlocksButtonVariant { primary, secondary, outline, ghost, destructive }

/// Sizes for [BlocksButton]
enum BlocksButtonSize { sm, md, lg }

/// A versatile button component matching the blocks.so design system.
///
/// ```dart
/// BlocksButton(label: 'Sign in', onPressed: () {})
/// BlocksButton.destructive(label: 'Delete', onPressed: () {})
/// BlocksButton(label: 'Cancel', variant: BlocksButtonVariant.outline, onPressed: () {})
/// ```
class BlocksButton extends StatelessWidget {
  const BlocksButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = BlocksButtonVariant.primary,
    this.size = BlocksButtonSize.md,
    this.leading,
    this.trailing,
    this.isLoading = false,
    this.fullWidth = false,
  });

  /// Convenience constructor for destructive/danger actions
  const BlocksButton.destructive({
    super.key,
    required this.label,
    this.onPressed,
    this.size = BlocksButtonSize.md,
    this.leading,
    this.trailing,
    this.isLoading = false,
    this.fullWidth = false,
  }) : variant = BlocksButtonVariant.destructive;

  final String label;
  final VoidCallback? onPressed;
  final BlocksButtonVariant variant;
  final BlocksButtonSize size;
  final Widget? leading;
  final Widget? trailing;
  final bool isLoading;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final EdgeInsetsGeometry padding = switch (size) {
      BlocksButtonSize.sm => const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      BlocksButtonSize.md => const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      BlocksButtonSize.lg => const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
    };

    final double fontSize = switch (size) {
      BlocksButtonSize.sm => 13,
      BlocksButtonSize.md => 14,
      BlocksButtonSize.lg => 15,
    };

    final double iconSize = switch (size) {
      BlocksButtonSize.sm => 14,
      BlocksButtonSize.md => 16,
      BlocksButtonSize.lg => 18,
    };

    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppColors.radiusMd),
    );

    Widget child = _buildLabel(label, fontSize, iconSize);

    switch (variant) {
      case BlocksButtonVariant.primary:
        final bg = isDark ? AppColors.primaryDark : AppColors.primaryLight;
        final fg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
        return _wrap(
          ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: bg,
              foregroundColor: fg,
              disabledBackgroundColor: bg.withValues(alpha: 0.5),
              elevation: 0,
              padding: padding,
              shape: shape,
            ),
            child: child,
          ),
        );

      case BlocksButtonVariant.secondary:
        final bg = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
        final fg = isDark ? AppColors.secondaryForegroundDark : AppColors.secondaryForegroundLight;
        return _wrap(
          ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: bg,
              foregroundColor: fg,
              disabledBackgroundColor: bg.withValues(alpha: 0.5),
              elevation: 0,
              padding: padding,
              shape: shape,
            ),
            child: child,
          ),
        );

      case BlocksButtonVariant.outline:
        final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
        final border = isDark ? AppColors.borderDark : AppColors.borderLight;
        return _wrap(
          OutlinedButton(
            onPressed: isLoading ? null : onPressed,
            style: OutlinedButton.styleFrom(
              foregroundColor: fg,
              side: BorderSide(color: border),
              padding: padding,
              shape: shape,
            ),
            child: child,
          ),
        );

      case BlocksButtonVariant.ghost:
        final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
        return _wrap(
          TextButton(
            onPressed: isLoading ? null : onPressed,
            style: TextButton.styleFrom(
              foregroundColor: fg,
              padding: padding,
              shape: shape,
            ),
            child: child,
          ),
        );

      case BlocksButtonVariant.destructive:
        return _wrap(
          ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.destructiveLight,
              foregroundColor: Colors.white,
              disabledBackgroundColor: AppColors.destructiveLight.withValues(alpha: 0.5),
              elevation: 0,
              padding: padding,
              shape: shape,
            ),
            child: child,
          ),
        );
    }
  }

  Widget _buildLabel(String text, double fontSize, double iconSize) {
    final textWidget = isLoading
        ? SizedBox(
            width: 14,
            height: 14,
            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
          )
        : Text(text, style: GoogleFonts.inter(fontSize: fontSize, fontWeight: FontWeight.w500));

    if (leading == null && trailing == null) return textWidget;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (leading != null) ...[
          SizedBox(width: iconSize, height: iconSize, child: leading),
          const SizedBox(width: 6),
        ],
        textWidget,
        if (trailing != null) ...[
          const SizedBox(width: 6),
          SizedBox(width: iconSize, height: iconSize, child: trailing),
        ],
      ],
    );
  }

  Widget _wrap(Widget button) {
    if (!fullWidth) return button;
    return SizedBox(width: double.infinity, child: button);
  }
}
