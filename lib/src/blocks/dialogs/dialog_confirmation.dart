import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-01: Payment Confirmation Dialog
///
/// A centered dialog with a success icon, title, description, and a
/// full-width "Go back to dashboard" button.
///
/// Web source: blocks.so/dialog-01 (Dialog Confirmation)
///
/// Usage:
/// ```dart
/// import 'package:blocks_flutter/blocks_flutter.dart';
///
/// showDialog(
///   context: context,
///   builder: (_) => const DialogConfirmation(),
/// );
/// ```
class DialogConfirmation extends StatelessWidget {
  const DialogConfirmation({super.key});

  /// Convenience method — shows the dialog
  static Future<void> show(BuildContext context) {
    return showDialog(context: context, builder: (_) => const DialogConfirmation());
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final textColor = isDark
        ? AppColors.foregroundDark
        : AppColors.foregroundLight;
    final mutedColor = isDark
        ? AppColors.mutedForegroundDark
        : AppColors.mutedForegroundLight;

    return Dialog(
      backgroundColor: bgColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        side: BorderSide(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Success Icon ──────────────────────────────────
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.successBackground,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: AppColors.successForeground,
                size: 24,
              ),
            ),

            const SizedBox(height: 16),

            // ── Title ─────────────────────────────────────────
            Text(
              'Payment successful',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),

            const SizedBox(height: 8),

            // ── Description ───────────────────────────────────
            Text(
              'Lorem ipsum dolor sit amet consectetur adipisicing elit. '
              'Consequatur amet labore.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: mutedColor,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            // ── Button ────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.of(context).pop(),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isDark
                      ? AppColors.primaryDark
                      : AppColors.primaryLight,
                  foregroundColor: isDark
                      ? AppColors.primaryForegroundDark
                      : AppColors.primaryForegroundLight,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppColors.radiusMd),
                  ),
                ),
                child: Text(
                  'Go back to dashboard',
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
