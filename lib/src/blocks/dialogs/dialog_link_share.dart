import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-08: Link Share + Toggles
///
/// Share a link with copy button, privacy toggle, and permission settings.
/// Web source: blocks.so/dialog-08
class DialogLinkShare extends StatefulWidget {
  const DialogLinkShare({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogLinkShare());

  @override
  State<DialogLinkShare> createState() => _Dialog08State();
}

class _Dialog08State extends State<DialogLinkShare> {
  bool _isPublic = true;
  bool _allowEditing = false;
  bool _allowComments = true;
  bool _copied = false;

  static const _shareUrl = 'https://blocks.so/share/abc123xyz';

  Future<void> _copyLink() async {
    await Clipboard.setData(const ClipboardData(text: _shareUrl));
    setState(() => _copied = true);
    await Future.delayed(const Duration(seconds: 2));
    if (mounted) setState(() => _copied = false);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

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
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Share link',
                  style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.close, size: 18, color: muted),
                  style: IconButton.styleFrom(
                    minimumSize: const Size(28, 28),
                    padding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Share this link with others to give them access.',
              style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
            ),
            const SizedBox(height: 20),

            // Link + Copy
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: inputFill,
                borderRadius: BorderRadius.circular(AppColors.radiusMd),
                border: Border.all(color: border),
              ),
              child: Row(
                children: [
                  Icon(Icons.link_rounded, size: 16, color: muted),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _shareUrl,
                      style: GoogleFonts.inter(fontSize: 13, color: fg),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _copyLink,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: _copied
                          ? Icon(Icons.check_rounded, size: 16, color: Colors.green, key: const ValueKey('check'))
                          : Icon(Icons.copy_rounded, size: 16, color: muted, key: const ValueKey('copy')),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Public toggle
            _ToggleRow(
              isDark: isDark,
              fg: fg,
              muted: muted,
              border: border,
              icon: _isPublic ? Icons.public_rounded : Icons.lock_outline_rounded,
              label: _isPublic ? 'Public access' : 'Private',
              subtitle: _isPublic ? 'Anyone with the link can view' : 'Only invited people can access',
              value: _isPublic,
              onChanged: (v) => setState(() => _isPublic = v),
            ),

            Divider(color: border, height: 28),

            // Permissions
            Text(
              'Permissions',
              style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: muted),
            ),
            const SizedBox(height: 12),

            _ToggleRow(
              isDark: isDark,
              fg: fg,
              muted: muted,
              border: border,
              icon: Icons.edit_outlined,
              label: 'Allow editing',
              subtitle: 'Others can make changes',
              value: _allowEditing,
              onChanged: (v) => setState(() => _allowEditing = v),
            ),
            const SizedBox(height: 12),
            _ToggleRow(
              isDark: isDark,
              fg: fg,
              muted: muted,
              border: border,
              icon: Icons.chat_bubble_outline_rounded,
              label: 'Allow comments',
              subtitle: 'Others can leave comments',
              value: _allowComments,
              onChanged: (v) => setState(() => _allowComments = v),
            ),

            const SizedBox(height: 24),

            // Done button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: primaryFg,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Done', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.isDark,
    required this.fg,
    required this.muted,
    required this.border,
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final bool isDark;
  final Color fg;
  final Color muted;
  final Color border;
  final IconData icon;
  final String label;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: isDark ? AppColors.secondaryDark : AppColors.secondaryLight,
            borderRadius: BorderRadius.circular(AppColors.radiusSm),
            border: Border.all(color: border),
          ),
          child: Icon(icon, size: 16, color: fg),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
              Text(subtitle, style: GoogleFonts.inter(fontSize: 12, color: muted)),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: isDark ? AppColors.primaryDark : AppColors.primaryLight,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ],
    );
  }
}
