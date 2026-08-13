import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-02: Email, Password + Google
///
/// Standard login form with email, password fields and Google button.
/// Web source: blocks.so/login-02
class LoginEmailPasswordGoogle extends StatefulWidget {
  final bool useScaffold;
  const LoginEmailPasswordGoogle({ this.useScaffold = true, super.key, this.onSignIn, this.onGoogleSignIn });

  final void Function(String email, String password)? onSignIn;
  final VoidCallback? onGoogleSignIn;

  @override
  State<LoginEmailPasswordGoogle> createState() => _Login02State();
}

class _Login02State extends State<LoginEmailPasswordGoogle> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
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
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 40, height: 40,
                        decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                        child: Icon(Icons.grid_view_rounded, size: 22, color: primaryFg),
                      ),
                      const SizedBox(height: 20),
                      Text('Sign in', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg)),
                      const SizedBox(height: 8),
                      Text('Enter your credentials to access your account',
                          style: GoogleFonts.inter(fontSize: 14, color: muted), textAlign: TextAlign.center),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                // Google button first
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: widget.onGoogleSignIn,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fg,
                      side: BorderSide(color: border),
                      padding: const EdgeInsets.symmetric(vertical: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.g_mobiledata_rounded, size: 20, color: AppColors.chartBlue),
                      const SizedBox(width: 6),
                      Text('Continue with Google', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                    ]),
                  ),
                ),
                const SizedBox(height: 16),

                // Divider
                Row(children: [
                  Expanded(child: Divider(color: border)),
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('or continue with email', style: GoogleFonts.inter(fontSize: 12, color: muted))),
                  Expanded(child: Divider(color: border)),
                ]),
                const SizedBox(height: 16),

                // Email
                Text('Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                const SizedBox(height: 6),
                TextField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.inter(fontSize: 14, color: fg), decoration: deco('you@example.com')),
                const SizedBox(height: 16),

                // Password
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Password', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                  GestureDetector(onTap: () {},
                      child: Text('Forgot password?', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg))),
                ]),
                const SizedBox(height: 6),
                TextField(
                  controller: _passCtrl,
                  obscureText: _obscure,
                  style: GoogleFonts.inter(fontSize: 14, color: fg),
                  decoration: deco('••••••••', suffix: IconButton(
                    icon: Icon(_obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, size: 18, color: muted),
                    onPressed: () => setState(() => _obscure = !_obscure),
                  )),
                ),
                const SizedBox(height: 24),

                // Sign in button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => widget.onSignIn?.call(_emailCtrl.text, _passCtrl.text),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Sign in', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
                const SizedBox(height: 20),

                Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text("Don't have an account? ", style: GoogleFonts.inter(fontSize: 13, color: muted)),
                  GestureDetector(onTap: () {},
                      child: Text('Sign up', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg))),
                ])),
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
