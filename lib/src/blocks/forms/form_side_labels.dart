import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Form-02: Profile Settings Form
///
/// User profile settings with avatar, name, bio, and social links.
/// Web source: blocks.so/form-02
class FormSideLabels extends StatefulWidget {
  final bool useScaffold;
  const FormSideLabels({ this.useScaffold = true, super.key, this.onSave });

  final void Function(Map<String, String> data)? onSave;

  @override
  State<FormSideLabels> createState() => _Form02State();
}

class _Form02State extends State<FormSideLabels> {
  final _nameCtrl = TextEditingController(text: 'Alex Johnson');
  final _usernameCtrl = TextEditingController(text: 'alexjohnson');
  final _bioCtrl = TextEditingController(text: 'Product designer & developer building beautiful things.');
  final _emailCtrl = TextEditingController(text: 'alex@example.com');
  final _twitterCtrl = TextEditingController(text: '@alexjohnson');
  final _websiteCtrl = TextEditingController(text: 'https://alexjohnson.dev');
  int _avatarColor = 0;

  static const _avatarColors = [
    AppColors.chartIndigo, AppColors.chartCyan, AppColors.chartAmber,
    AppColors.chartGreen, AppColors.chartPurple, AppColors.chartRed,
  ];

  @override
  void dispose() {
    for (final c in [_nameCtrl, _usernameCtrl, _bioCtrl, _emailCtrl, _twitterCtrl, _websiteCtrl]) {
      c.dispose();
    }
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

    InputDecoration deco(String label, {String? hint, String? prefix}) => InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.inter(fontSize: 13, color: muted),
      hintText: hint,
      hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
      prefixText: prefix,
      prefixStyle: GoogleFonts.inter(fontSize: 14, color: muted),
      filled: true, fillColor: inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
    required this.hint, required this.fg, required this.muted,
    required this.border, required this.fill,
  });

  final TextEditingController ctrl;
  final IconData icon;
  final String label;
  final String hint;
  final Color fg;
  final Color muted;
  final Color border;
  final Color fill;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: ctrl,
      style: GoogleFonts.inter(fontSize: 14, color: fg),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.inter(fontSize: 13, color: muted),
        hintText: hint,
        hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
        prefixIcon: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Icon(icon, size: 18, color: muted),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
        filled: true, fillColor: fill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
      ),
    );
  }
}
