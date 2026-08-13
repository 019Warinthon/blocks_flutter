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
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
    );

    final selectedColor = _avatarColors[_avatarColor];

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Profile', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg)),
                const SizedBox(height: 4),
                Text('Manage your public profile information.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                const SizedBox(height: 24),

                // Avatar section
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
                  child: Row(children: [
                    // Avatar preview
                    Container(
                      width: 64, height: 64,
                      decoration: BoxDecoration(color: selectedColor.withValues(alpha: 0.15), shape: BoxShape.circle),
                      child: Center(child: Text(
                        _nameCtrl.text.isNotEmpty ? _nameCtrl.text[0].toUpperCase() : 'A',
                        style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: selectedColor),
                      )),
                    ),
                    const SizedBox(width: 16),
                    Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Avatar color', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
                        const SizedBox(height: 8),
                        Row(
                          children: List.generate(_avatarColors.length, (i) => GestureDetector(
                            onTap: () => setState(() => _avatarColor = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              width: 24, height: 24,
                              margin: const EdgeInsets.only(right: 8),
                              decoration: BoxDecoration(
                                color: _avatarColors[i],
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: i == _avatarColor ? fg : Colors.transparent,
                                  width: 2,
                                ),
                              ),
                              child: i == _avatarColor
                                  ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
                                  : null,
                            ),
                          )),
                        ),
                      ],
                    )),
                  ]),
                ),
                const SizedBox(height: 16),

                // Main fields card
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Personal info', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
                      const SizedBox(height: 16),

                      // Name row
                      LayoutBuilder(builder: (ctx, c) {
                        final wide = c.maxWidth > 380;
                        final fields = [
                          TextField(controller: _nameCtrl, style: GoogleFonts.inter(fontSize: 14, color: fg), decoration: deco('Full name', hint: 'John Doe'),
                              onChanged: (_) => setState(() {})),
                          TextField(controller: _usernameCtrl, style: GoogleFonts.inter(fontSize: 14, color: fg), decoration: deco('Username', prefix: '@')),
                        ];
                        return wide
                            ? Row(children: [Expanded(child: fields[0]), const SizedBox(width: 12), Expanded(child: fields[1])])
                            : Column(children: [fields[0], const SizedBox(height: 12), fields[1]]);
                      }),
                      const SizedBox(height: 12),

                      TextField(
                        controller: _emailCtrl,
                        keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.inter(fontSize: 14, color: fg),
                        decoration: deco('Email', hint: 'you@example.com'),
                      ),
                      const SizedBox(height: 12),

                      TextField(
                        controller: _bioCtrl,
                        maxLines: 3,
                        style: GoogleFonts.inter(fontSize: 14, color: fg),
                        decoration: deco('Bio', hint: 'Tell us a little about yourself...'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Social links
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('Social links', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
                    const SizedBox(height: 16),

                    _SocialField(ctrl: _twitterCtrl, icon: Icons.alternate_email_rounded, label: 'Twitter', hint: '@username', fg: fg, muted: muted, border: border, fill: inputFill),
                    const SizedBox(height: 12),
                    _SocialField(ctrl: _websiteCtrl, icon: Icons.link_rounded, label: 'Website', hint: 'https://...', fg: fg, muted: muted, border: border, fill: inputFill),
                  ]),
                ),
                const SizedBox(height: 20),

                Row(mainAxisAlignment: MainAxisAlignment.end, children: [
                  OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fg, side: BorderSide(color: border),
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Cancel', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => widget.onSave?.call({
                      'name': _nameCtrl.text, 'username': _usernameCtrl.text,
                      'bio': _bioCtrl.text, 'email': _emailCtrl.text,
                    }),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Save changes', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ]),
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

class _SocialField extends StatelessWidget {
  const _SocialField({
    required this.ctrl, required this.icon, required this.label,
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
