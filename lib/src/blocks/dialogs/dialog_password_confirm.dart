import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-05: Delete Workspace with Password Confirmation
///
/// Web source: blocks.so/dialog-05
class DialogPasswordConfirm extends StatefulWidget {
  const DialogPasswordConfirm({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogPasswordConfirm());

  @override
  State<DialogPasswordConfirm> createState() => _Dialog05State();
}

class _Dialog05State extends State<DialogPasswordConfirm> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputLight;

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
            Text('Delete workspace', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
            const SizedBox(height: 8),
            Text(
              'All workspace data will be permanently deleted. There is no coming back after you press delete.',
              style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
            ),
            const SizedBox(height: 20),
            Text('Confirm password', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
            const SizedBox(height: 8),
            TextField(
              obscureText: _obscure,
              decoration: InputDecoration(
                hintText: 'Password',
                hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                filled: true,
                fillColor: inputFill,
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
                    child: Text('Delete workspace permanently', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
