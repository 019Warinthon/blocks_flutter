import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-12: Notification Preferences
///
/// Toggle notification channels (email, push, SMS) per category.
/// Web source: blocks.so/dialog-12
class DialogNotificationPrefs extends StatefulWidget {
  const DialogNotificationPrefs({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogNotificationPrefs());

  @override
  State<DialogNotificationPrefs> createState() => _Dialog12State();
}

class _Dialog12State extends State<DialogNotificationPrefs> {
  final Map<String, Map<String, bool>> _prefs = {
    'Security alerts': {'Email': true, 'Push': true, 'SMS': false},
    'Product updates': {'Email': true, 'Push': false, 'SMS': false},
    'Team activity': {'Email': false, 'Push': true, 'SMS': false},
    'Billing & usage': {'Email': true, 'Push': false, 'SMS': true},
    'Marketing': {'Email': false, 'Push': false, 'SMS': false},
  };

  static const _channels = ['Email', 'Push', 'SMS'];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

    return Dialog(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        side: BorderSide(color: border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Notification preferences',
                          style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Choose how you want to be notified.',
                          style: GoogleFonts.inter(fontSize: 14, color: muted),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, size: 18, color: muted),
                    style: IconButton.styleFrom(minimumSize: const Size(28, 28), padding: EdgeInsets.zero),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Column headers
              Padding(
                padding: const EdgeInsets.only(left: 0),
                child: Row(
                  children: [
                    const Expanded(flex: 5, child: SizedBox()),
                    ..._channels.map(
                      (c) => Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            c,
                            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Divider(color: border, height: 1),

              // Rows
              ..._prefs.entries.map((entry) {
                final category = entry.key;
                final channels = entry.value;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: Text(
                              category,
                              style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg),
                            ),
                          ),
                          ..._channels.map(
                            (c) => Expanded(
                              flex: 2,
                              child: Center(
                                child: _CheckBox(
                                  value: channels[c]!,
                                  primary: primary,
                                  border: border,
                                  onChanged: (v) => setState(() => channels[c] = v),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(color: border, height: 1),
                  ],
                );
              }),

              const SizedBox(height: 20),

              // Actions
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fg,
                      side: BorderSide(color: border),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Cancel', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: primaryFg,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Save preferences', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Custom animated checkbox
class _CheckBox extends StatelessWidget {
  const _CheckBox({
    required this.value,
    required this.primary,
    required this.border,
    required this.onChanged,
  });

  final bool value;
  final Color primary;
  final Color border;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          color: value ? primary : Colors.transparent,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: value ? primary : border, width: 1.5),
        ),
        child: value
            ? const Icon(Icons.check_rounded, size: 12, color: Colors.white)
            : null,
      ),
    );
  }
}
