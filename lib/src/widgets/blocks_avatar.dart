import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

/// Sizes for [BlocksAvatar]
enum BlocksAvatarSize { xs, sm, md, lg, xl }

/// An avatar component with image, initials fallback, and online indicator.
///
/// ```dart
/// // With network image
/// BlocksAvatar(imageUrl: 'https://...')
///
/// // With initials fallback
/// BlocksAvatar(name: 'John Doe')
///
/// // With size + online indicator
/// BlocksAvatar(name: 'Jane', size: BlocksAvatarSize.lg, isOnline: true)
/// ```
class BlocksAvatar extends StatelessWidget {
  const BlocksAvatar({
    super.key,
    this.imageUrl,
    this.name,
    this.size = BlocksAvatarSize.md,
    this.isOnline,
    this.borderColor,
    this.backgroundColor,
    this.onTap,
  }) : assert(imageUrl != null || name != null, 'Provide either imageUrl or name');

  final String? imageUrl;
  final String? name;
  final BlocksAvatarSize size;
  final bool? isOnline;
  final Color? borderColor;
  final Color? backgroundColor;
  final VoidCallback? onTap;

  double get _dimension => switch (size) {
        BlocksAvatarSize.xs => 24,
        BlocksAvatarSize.sm => 32,
        BlocksAvatarSize.md => 40,
        BlocksAvatarSize.lg => 48,
        BlocksAvatarSize.xl => 64,
      };

  double get _fontSize => switch (size) {
        BlocksAvatarSize.xs => 9,
        BlocksAvatarSize.sm => 12,
        BlocksAvatarSize.md => 15,
        BlocksAvatarSize.lg => 18,
        BlocksAvatarSize.xl => 24,
      };

  double get _indicatorSize => switch (size) {
        BlocksAvatarSize.xs => 7,
        BlocksAvatarSize.sm => 9,
        BlocksAvatarSize.md => 11,
        BlocksAvatarSize.lg => 13,
        BlocksAvatarSize.xl => 17,
      };

  String _getInitials() {
    if (name == null || name!.trim().isEmpty) return '?';
    final parts = name!.trim().split(' ');
    if (parts.length == 1) return parts[0][0].toUpperCase();
    return '${parts[0][0]}${parts.last[0]}'.toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = backgroundColor ??
        (isDark ? AppColors.secondaryDark : AppColors.secondaryLight);
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final border = borderColor ?? (isDark ? AppColors.borderDark : AppColors.borderLight);

    Widget avatar = Container(
      width: _dimension,
      height: _dimension,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: bg,
        border: Border.all(color: border, width: 1.5),
      ),
      child: ClipOval(
        child: imageUrl != null
            ? Image.network(
                imageUrl!,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _initialsWidget(fg),
              )
            : _initialsWidget(fg),
      ),
    );

    if (isOnline != null) {
      avatar = Stack(
        clipBehavior: Clip.none,
        children: [
          avatar,
          Positioned(
            right: 0,
            bottom: 0,
            child: Container(
              width: _indicatorSize,
              height: _indicatorSize,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isOnline! ? AppColors.success : AppColors.mutedForegroundLight,
                border: Border.all(
                  color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                  width: 1.5,
                ),
              ),
            ),
          ),
        ],
      );
    }

    if (onTap != null) {
      avatar = GestureDetector(onTap: onTap, child: avatar);
    }

    return avatar;
  }

  Widget _initialsWidget(Color fg) => Center(
        child: Text(
          _getInitials(),
          style: GoogleFonts.inter(
            fontSize: _fontSize,
            fontWeight: FontWeight.w600,
            color: fg,
          ),
        ),
      );
}

/// A stacked group of avatars
///
/// ```dart
/// BlocksAvatarGroup(
///   names: ['Alice', 'Bob', 'Charlie', 'Dave'],
///   max: 3,
/// )
/// ```
class BlocksAvatarGroup extends StatelessWidget {
  const BlocksAvatarGroup({
    super.key,
    required this.names,
    this.imageUrls,
    this.max = 4,
    this.size = BlocksAvatarSize.sm,
  });

  final List<String> names;
  final List<String?>? imageUrls;
  final int max;
  final BlocksAvatarSize size;

  double get _dim => switch (size) {
        BlocksAvatarSize.xs => 24,
        BlocksAvatarSize.sm => 32,
        BlocksAvatarSize.md => 40,
        BlocksAvatarSize.lg => 48,
        BlocksAvatarSize.xl => 64,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final visible = names.take(max).toList();
    final overflow = names.length - max;
    final overlap = _dim * 0.35;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: _dim,
          width: _dim + (visible.length - 1) * (_dim - overlap),
          child: Stack(
            children: [
              for (int i = 0; i < visible.length; i++)
                Positioned(
                  left: i * (_dim - overlap),
                  child: BlocksAvatar(
                    name: visible[i],
                    imageUrl: imageUrls != null && i < imageUrls!.length ? imageUrls![i] : null,
                    size: size,
                    borderColor: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                  ),
                ),
            ],
          ),
        ),
        if (overflow > 0) ...[
          const SizedBox(width: 6),
          Text(
            '+$overflow',
            style: GoogleFonts.inter(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight,
            ),
          ),
        ],
      ],
    );
  }
}
