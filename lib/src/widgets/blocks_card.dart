import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// A card container matching the blocks.so design system.
///
/// ```dart
/// BlocksCard(
///   child: Text('Hello'),
/// )
///
/// BlocksCard(
///   padding: EdgeInsets.all(20),
///   child: Column(children: [...]),
/// )
/// ```
class BlocksCard extends StatelessWidget {
  const BlocksCard({
    super.key,
    required this.child,
    this.padding,
    this.header,
    this.footer,
    this.onTap,
    this.borderRadius,
  });

  /// Convenience: card with title + description header
  factory BlocksCard.titled({
    Key? key,
    required String title,
    String? description,
    required Widget child,
    Widget? footer,
    EdgeInsetsGeometry? padding,
    VoidCallback? onTap,
  }) {
    return _TitledCard(
      key: key,
      title: title,
      description: description,
      footer: footer,
      padding: padding,
      onTap: onTap,
      child: child,
    );
  }

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final Widget? header;
  final Widget? footer;
  final VoidCallback? onTap;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final radius = borderRadius ?? AppColors.radiusXl;

    Widget card = Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null) ...[
            Padding(
              padding: padding ?? const EdgeInsets.all(AppColors.spacingLg),
              child: header,
            ),
            Divider(color: border, height: 1),
          ],
          Padding(
            padding: padding ?? const EdgeInsets.all(AppColors.spacingLg),
            child: child,
          ),
          if (footer != null) ...[
            Divider(color: border, height: 1),
            Padding(
              padding: padding ?? const EdgeInsets.symmetric(
                horizontal: AppColors.spacingLg,
                vertical: AppColors.spacingMd,
              ),
              child: footer,
            ),
          ],
        ],
      ),
    );

    if (onTap != null) {
      card = Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(radius),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(radius),
          child: card,
        ),
      );
    }

    return card;
  }
}

/// Internal titled card implementation
class _TitledCard extends BlocksCard {
  const _TitledCard({
    super.key,
    required this.title,
    this.description,
    required super.child,
    super.footer,
    super.padding,
    super.onTap,
  });

  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;

    return Container(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Card header
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppColors.spacingLg,
              AppColors.spacingLg,
              AppColors.spacingLg,
              AppColors.spacingMd,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: fg,
                  ),
                ),
                if (description != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    description!,
                    style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.4),
                  ),
                ],
              ],
            ),
          ),
          Divider(color: border, height: 1),
          // Content
          Padding(
            padding: padding ?? const EdgeInsets.all(AppColors.spacingLg),
            child: child,
          ),
          if (footer != null) ...[
            Divider(color: border, height: 1),
            Padding(
              padding: padding ??
                  const EdgeInsets.symmetric(
                    horizontal: AppColors.spacingLg,
                    vertical: AppColors.spacingMd,
                  ),
              child: footer,
            ),
          ],
        ],
      ),
    );
  }
}
