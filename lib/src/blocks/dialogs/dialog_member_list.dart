import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-07: Deactivate 2FA with Email + Password fields
///
/// Web source: blocks.so/dialog-07
class DialogMemberList extends StatefulWidget {
  const DialogMemberList({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogMemberList());

  @override
  State<DialogMemberList> createState() => _Dialog07State();
}

class _Dialog07State extends State<DialogMemberList> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputLight;

    InputDecoration inputDeco(String hint, {bool disabled = false}) =>
        InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
          filled: true,
          fillColor: disabled ? mutedFill(isDark) : inputFill,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusMd),
            borderSide: BorderSide(color: border),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusMd),
            borderSide: BorderSide(color: border),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusMd),
            borderSide: BorderSide(color: fg, width: 1.5),
          ),
        );

    return Dialog(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        side: BorderSide(color: border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Deactivate two-step authentication',
              style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg),
            ),
            const SizedBox(height: 8),
            Text(
              'Enter your password to deactivate the two-step authentication login. Make sure to have your smartphone ready.',
              style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
            ),
            const SizedBox(height: 20),
            // Email (disabled)
            Text('Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
            const SizedBox(height: 8),
            TextField(
              enabled: false,
              decoration: inputDeco('ephraim@blocks.so', disabled: true),
              style: GoogleFonts.inter(fontSize: 14, color: muted),
            ),
            const SizedBox(height: 16),
            // Password
            Text('Confirm password', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
            const SizedBox(height: 8),
            TextField(
              obscureText: _obscure,
              decoration: inputDeco('Password').copyWith(
                fillColor: inputFill,
                suffixIcon: IconButton(
                  icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: muted),
                  onPressed: () => setState(() => _obscure = !_obscure),
                ),
              ),
              style: GoogleFonts.inter(fontSize: 14, color: fg),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fg,
                      side: BorderSide(color: border),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Cancel', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.destructiveLight,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Deactivate', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color mutedFill(bool isDark) =>
      isDark ? AppColors.mutedDark : AppColors.secondaryLight;
}
