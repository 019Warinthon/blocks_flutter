import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-08: SSO / Enterprise Sign-in
///
/// Company domain-based SSO with workspace URL input.
/// Web source: blocks.so/login-08
class LoginSSO extends StatefulWidget {
  final bool useScaffold;
  const LoginSSO({ this.useScaffold = true, super.key, this.onContinue, this.onBack });

  final void Function(String domain)? onContinue;
  final VoidCallback? onBack;

  @override
  State<LoginSSO> createState() => _Login08State();
}

class _Login08State extends State<LoginSSO> {
  final _domainCtrl = TextEditingController();

  @override
  void dispose() {
    _domainCtrl.dispose();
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
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    color: secondary, borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: border),
                  ),
                  child: Icon(Icons.corporate_fare_rounded, size: 24, color: fg),
                ),
                const SizedBox(height: 20),

                Text('Enterprise SSO', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg)),
                const SizedBox(height: 8),
                Text(
                  'Sign in with your organization\'s identity provider.',
                  style: GoogleFonts.inter(fontSize: 14, color: muted),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Domain input
                Align(alignment: Alignment.centerLeft,
                    child: Text('Workspace URL', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg))),
                const SizedBox(height: 6),
                TextField(
                  controller: _domainCtrl,
                  style: GoogleFonts.inter(fontSize: 14, color: fg),
                  decoration: InputDecoration(
                    hintText: 'your-company',
                    hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                    filled: true,
                    fillColor: inputFill,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    suffixText: '.blocks.so',
                    suffixStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Enter your company's unique workspace name",
                    style: GoogleFonts.inter(fontSize: 12, color: muted),
                  ),
                ),
                const SizedBox(height: 24),

                // Continue
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => widget.onContinue?.call(_domainCtrl.text),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Continue with SSO', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
                const SizedBox(height: 16),

                // Separator
                Row(children: [
                  Expanded(child: Divider(color: border)),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('or', style: GoogleFonts.inter(fontSize: 12, color: muted))),
                  Expanded(child: Divider(color: border)),
                ]),
                const SizedBox(height: 16),

                // Back to regular login
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: widget.onBack ?? () => Navigator.maybePop(context),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fg, side: BorderSide(color: border),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Sign in with email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                  ),
                ),
                const SizedBox(height: 24),

                // Trusted by
                Text('Trusted by teams at', style: GoogleFonts.inter(fontSize: 12, color: muted)),
                const SizedBox(height: 12),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  'Vercel', 'Stripe', 'Linear', 'Notion',
                ].map((name) => Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(name, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted)),
                )).toList()),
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
