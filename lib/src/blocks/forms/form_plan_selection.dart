import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Form-05: Account Settings Form
///
/// Multi-section account settings: password change, notification toggles,
/// danger zone with account deletion.
/// Web source: blocks.so/form-05
class FormPlanSelection extends StatefulWidget {
  final bool useScaffold;
  const FormPlanSelection({ this.useScaffold = true, super.key, this.onSave, this.onDeleteAccount });

  final VoidCallback? onSave;
  final VoidCallback? onDeleteAccount;

  @override
  State<FormPlanSelection> createState() => _Form05State();
}

class _Form05State extends State<FormPlanSelection> {
  final _currentPwCtrl = TextEditingController();
  final _newPwCtrl = TextEditingController();
  final _confirmPwCtrl = TextEditingController();
  bool _obscureCurrent = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  // Notification toggles
  bool _emailNotifs = true;
  bool _pushNotifs = false;
  bool _weeklyDigest = true;
  bool _productUpdates = true;
  bool _securityAlerts = true;

  bool _showDeleteConfirm = false;

  @override
  void dispose() {
    _currentPwCtrl.dispose();
    _newPwCtrl.dispose();
    _confirmPwCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputBackgroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    InputDecoration pwDeco(String label, bool obscure, VoidCallback toggle) => InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.inter(fontSize: 13, color: muted),
      filled: true, fillColor: inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      suffixIcon: IconButton(
        icon: Icon(obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: muted),
        onPressed: toggle,
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
    );

    Widget sectionCard({required String title, String? subtitle, required Widget child}) => Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
            if (subtitle != null) ...[
              const SizedBox(height: 3),
              Text(subtitle, style: GoogleFonts.inter(fontSize: 13, color: muted)),
            ],
          ]),
        ),
        Divider(color: border, height: 24),
        Padding(padding: const EdgeInsets.fromLTRB(20, 0, 20, 20), child: child),
      ]),
    );

    Widget notifRow(String label, String sub, bool value, ValueChanged<bool> onChanged) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
          Text(sub, style: GoogleFonts.inter(fontSize: 12, color: muted)),
        ])),
        Switch(
          value: value, onChanged: onChanged,
          activeThumbColor: primary,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
      ]),
    );

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Account Settings', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg)),
                const SizedBox(height: 4),
                Text('Manage your password, notifications, and account.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                const SizedBox(height: 24),

                // Password section
                sectionCard(
                  title: 'Change password',
                  subtitle: 'Use a strong password with letters, numbers, and symbols.',
                  child: Column(children: [
                    TextField(controller: _currentPwCtrl, obscureText: _obscureCurrent, style: GoogleFonts.inter(fontSize: 14, color: fg),
                        decoration: pwDeco('Current password', _obscureCurrent, () => setState(() => _obscureCurrent = !_obscureCurrent))),
                    const SizedBox(height: 12),
                    TextField(controller: _newPwCtrl, obscureText: _obscureNew, style: GoogleFonts.inter(fontSize: 14, color: fg),
                        decoration: pwDeco('New password', _obscureNew, () => setState(() => _obscureNew = !_obscureNew))),
                    const SizedBox(height: 12),
                    TextField(controller: _confirmPwCtrl, obscureText: _obscureConfirm, style: GoogleFonts.inter(fontSize: 14, color: fg),
                        decoration: pwDeco('Confirm new password', _obscureConfirm, () => setState(() => _obscureConfirm = !_obscureConfirm))),
                    const SizedBox(height: 16),
                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        onPressed: widget.onSave,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                        ),
                        child: Text('Update password', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                      ),
                    ),
                  ]),
                ),

                // Notifications section
                sectionCard(
                  title: 'Notifications',
                  subtitle: 'Choose how you receive notifications.',
                  child: Column(children: [
                    notifRow('Email notifications', 'Receive updates via email', _emailNotifs, (v) => setState(() => _emailNotifs = v)),
                    notifRow('Push notifications', 'Receive push alerts on your device', _pushNotifs, (v) => setState(() => _pushNotifs = v)),
                    notifRow('Weekly digest', 'A summary of activity each week', _weeklyDigest, (v) => setState(() => _weeklyDigest = v)),
                    notifRow('Product updates', 'News about new features and releases', _productUpdates, (v) => setState(() => _productUpdates = v)),
                    notifRow('Security alerts', 'Important alerts about your account', _securityAlerts, (v) => setState(() => _securityAlerts = v)),
                  ]),
                ),

                // Danger zone
                Container(
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(AppColors.radiusXl),
                    border: Border.all(color: AppColors.destructiveLight.withValues(alpha: 0.4)),
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Row(children: [
                        const Icon(Icons.warning_amber_rounded, size: 18, color: AppColors.destructiveLight),
                        const SizedBox(width: 8),
                        Text('Danger zone', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.destructiveLight)),
                      ]),
                    ),
                    Divider(color: AppColors.destructiveLight.withValues(alpha: 0.2), height: 24),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Delete account', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                        const SizedBox(height: 4),
                        Text('Once you delete your account, there is no going back. All your data will be permanently removed.',
                            style: GoogleFonts.inter(fontSize: 13, color: muted, height: 1.5)),
                        const SizedBox(height: 14),

                        if (!_showDeleteConfirm)
                          OutlinedButton(
                            onPressed: () => setState(() => _showDeleteConfirm = true),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.destructiveLight,
                              side: const BorderSide(color: AppColors.destructiveLight),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                            ),
                            child: Text('Delete my account', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                          )
                        else
                          Row(children: [
                            OutlinedButton(
                              onPressed: () => setState(() => _showDeleteConfirm = false),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: fg, side: BorderSide(color: border),
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                              ),
                              child: Text('Cancel', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              onPressed: widget.onDeleteAccount,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.destructiveLight, foregroundColor: AppColors.destructiveForegroundLight, elevation: 0,
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                              ),
                              child: Text('Yes, delete account', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
                            ),
                          ]),
                      ]),
                    ),
                  ]),
                ),
              ],
            ),
          ),
        ),
      );
        return widget.useScaffold
            ? Scaffold(
                backgroundColor: bg,
                body: bodyContent,
              )
            : bodyContent;
  }
}
