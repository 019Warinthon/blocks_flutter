import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-06: Create Workspace with Privacy Toggle
///
/// Web source: blocks.so/dialog-06
class DialogPrivacyToggle extends StatefulWidget {
  const DialogPrivacyToggle({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogPrivacyToggle());

  @override
  State<DialogPrivacyToggle> createState() => _Dialog06State();
}

class _Dialog06State extends State<DialogPrivacyToggle> {
  bool _isPrivate = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputLight;
    final mutedBg = isDark ? AppColors.mutedDark : AppColors.mutedLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

    return Dialog(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        side: BorderSide(color: border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Create workspace', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
                const SizedBox(height: 8),
                Text(
                  'Workspaces are shared environments where teams can connect to data sources, run queries and create reports.',
                  style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
                ),
                const SizedBox(height: 20),
                Text('Workspace Name *', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                const SizedBox(height: 8),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'My workspace',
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
                  ),
                  style: GoogleFonts.inter(fontSize: 14, color: fg),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: primaryFg,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Create workspace', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
          // Footer with Switch
          Container(
            decoration: BoxDecoration(
              color: mutedBg,
              borderRadius: const BorderRadius.vertical(bottom: Radius.circular(14)),
              border: Border(top: BorderSide(color: border)),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Switch(
                  value: _isPrivate,
                  onChanged: (v) => setState(() => _isPrivate = v),
                  activeThumbColor: fg,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Set workspace to private', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                      const SizedBox(height: 2),
                      Text('Only those invited can access or view', style: GoogleFonts.inter(fontSize: 13, color: muted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
