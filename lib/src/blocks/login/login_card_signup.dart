import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-05: Card Signup Form
///
/// Full signup form inside a card with name, email, password fields.
/// Web source: blocks.so/login-05
class LoginCardSignup extends StatefulWidget {
  final bool useScaffold;
  const LoginCardSignup({ this.useScaffold = true, super.key, this.onSignUp });

  final void Function(String name, String email, String password)? onSignUp;

  @override
  State<LoginCardSignup> createState() => _Login05State();
}

class _Login05State extends State<LoginCardSignup> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  bool _obscure = true;
  bool _obscureConfirm = true;
  bool _agreeTerms = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.secondaryLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputBackgroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

    InputDecoration deco(String hint, {Widget? suffix}) => InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
          filled: true,
          fillColor: inputFill,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          suffixIcon: suffix,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
        );

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              children: [
                // Header above card
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  child: Icon(Icons.grid_view_rounded, size: 22, color: primaryFg),
                ),
                const SizedBox(height: 20),
                Text('Create your account', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg)),
                const SizedBox(height: 8),
                Text('Fill in the details below to get started', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                const SizedBox(height: 24),

                // Card
                Container(
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(AppColors.radiusXl),
                    border: Border.all(color: border),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8, offset: const Offset(0, 2)),
                    ],
                  ),
                  padding: const EdgeInsets.all(24),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    // Name
                    Text('Full name', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                    const SizedBox(height: 6),
                    TextField(controller: _nameCtrl, style: GoogleFonts.inter(fontSize: 14, color: fg),
                        decoration: deco('John Doe')),
                    const SizedBox(height: 16),

                    // Email
                    Text('Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                    const SizedBox(height: 6),
                    TextField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress,
                        style: GoogleFonts.inter(fontSize: 14, color: fg), decoration: deco('you@example.com')),
                    const SizedBox(height: 16),

                    // Password
                    Text('Password', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _passCtrl, obscureText: _obscure,
                      style: GoogleFonts.inter(fontSize: 14, color: fg),
                      decoration: deco('At least 8 characters', suffix: IconButton(
                        icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: muted),
                        onPressed: () => setState(() => _obscure = !_obscure),
                      )),
                    ),
                    const SizedBox(height: 16),

                    // Confirm password
                    Text('Confirm password', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _confirmCtrl, obscureText: _obscureConfirm,
                      style: GoogleFonts.inter(fontSize: 14, color: fg),
                      decoration: deco('Repeat your password', suffix: IconButton(
                        icon: Icon(_obscureConfirm ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: muted),
                        onPressed: () => setState(() => _obscureConfirm = !_obscureConfirm),
                      )),
                    ),
                    const SizedBox(height: 16),

                    // Terms
                    GestureDetector(
                      onTap: () => setState(() => _agreeTerms = !_agreeTerms),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        SizedBox(width: 18, height: 18, child: Checkbox(
                          value: _agreeTerms,
                          onChanged: (v) => setState(() => _agreeTerms = v ?? false),
                          activeColor: primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          side: BorderSide(color: border),
                        )),
                        const SizedBox(width: 10),
                        Expanded(child: RichText(text: TextSpan(
                          style: GoogleFonts.inter(fontSize: 13, color: muted, height: 1.4),
                          children: [
                            const TextSpan(text: 'I agree to the '),
                            TextSpan(text: 'Terms of Service', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
                            const TextSpan(text: ' and '),
                            TextSpan(text: 'Privacy Policy', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
                          ],
                        ))),
                      ]),
                    ),
                    const SizedBox(height: 24),

                    // Submit
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _agreeTerms
                            ? () => widget.onSignUp?.call(_nameCtrl.text, _emailCtrl.text, _passCtrl.text)
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                          disabledBackgroundColor: isDark ? AppColors.secondaryDark : AppColors.borderLight,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                        ),
                        child: Text('Create account', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                      ),
                    ),
                  ]),
                ),

                const SizedBox(height: 20),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('Already have an account? ', style: GoogleFonts.inter(fontSize: 13, color: muted)),
                  GestureDetector(onTap: () {},
                      child: Text('Sign in', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg))),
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
