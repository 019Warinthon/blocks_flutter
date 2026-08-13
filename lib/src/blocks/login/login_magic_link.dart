import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-06: Magic Link + SSO
///
/// Passwordless sign-in — enter email to receive magic link, plus enterprise SSO option.
/// Web source: blocks.so/login-06
class LoginMagicLink extends StatefulWidget {
  final bool useScaffold;
  const LoginMagicLink({ this.useScaffold = true, super.key, this.onMagicLink, this.onSSO });

  final void Function(String email)? onMagicLink;
  final VoidCallback? onSSO;

  @override
  State<LoginMagicLink> createState() => _Login06State();
}

class _Login06State extends State<LoginMagicLink> {
  final _emailCtrl = TextEditingController();
  bool _sent = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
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
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _sent ? _successView(fg, muted, primary, primaryFg) : _formView(isDark, fg, muted, border, inputFill, primary, primaryFg, secondary),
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

  Widget _formView(bool isDark, Color fg, Color muted, Color border, Color inputFill, Color primary, Color primaryFg, Color secondary) {
    return Column(
      key: const ValueKey('form'),
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(AppColors.radiusMd)),
          child: Icon(Icons.grid_view_rounded, size: 22, color: primaryFg),
        ),
        const SizedBox(height: 20),
        Text('Sign in with magic link', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg), textAlign: TextAlign.center),
        const SizedBox(height: 8),
        Text("Enter your email and we'll send you a sign-in link — no password needed.",
            style: GoogleFonts.inter(fontSize: 14, color: muted), textAlign: TextAlign.center),
        const SizedBox(height: 32),

        // Email field
        Align(alignment: Alignment.centerLeft,
            child: Text('Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg))),
        const SizedBox(height: 6),
        TextField(
          controller: _emailCtrl, keyboardType: TextInputType.emailAddress,
          style: GoogleFonts.inter(fontSize: 14, color: fg),
          decoration: InputDecoration(
            hintText: 'you@example.com',
            hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
            filled: true, fillColor: inputFill,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            prefixIcon: Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Icon(Icons.mail_outline_rounded, size: 18, color: muted)),
            prefixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
          ),
        ),
        const SizedBox(height: 16),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              widget.onMagicLink?.call(_emailCtrl.text);
              setState(() => _sent = true);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Icon(Icons.send_rounded, size: 16),
              const SizedBox(width: 8),
              Text('Send magic link', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
            ]),
          ),
        ),
        const SizedBox(height: 20),

        Row(children: [
          Expanded(child: Divider(color: border)),
          Padding(padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('or', style: GoogleFonts.inter(fontSize: 12, color: muted))),
          Expanded(child: Divider(color: border)),
        ]),
        const SizedBox(height: 16),

        // SSO Button
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: widget.onSSO,
            style: OutlinedButton.styleFrom(
              foregroundColor: fg, side: BorderSide(color: border),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
            ),
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              Icon(Icons.corporate_fare_rounded, size: 18, color: muted),
              const SizedBox(width: 8),
              Text('Continue with SSO', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
            ]),
          ),
        ),
      ],
    );
  }

  Widget _successView(Color fg, Color muted, Color primary, Color primaryFg) {
    return Column(
      key: const ValueKey('success'),
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 56, height: 56,
          decoration: BoxDecoration(color: AppColors.successBackground, shape: BoxShape.circle),
          child: Icon(Icons.mail_outline_rounded, size: 28, color: AppColors.successForeground),
        ),
        const SizedBox(height: 20),
        Text('Check your email', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg), textAlign: TextAlign.center),
        const SizedBox(height: 12),
        Text(
          "We've sent a magic sign-in link to ${_emailCtrl.text.isNotEmpty ? _emailCtrl.text : 'your email'}. Click the link to sign in.",
          style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 28),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => setState(() => _sent = false),
            style: OutlinedButton.styleFrom(
              foregroundColor: fg,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
            ),
            child: Text('Use a different email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
        ),
      ],
    );
  }
}
