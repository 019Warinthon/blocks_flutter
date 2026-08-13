import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-01: Email + Google sign-in
///
/// Minimal login with email field and Google social button.
/// Web source: blocks.so/login-01
class LoginEmailGoogle extends StatefulWidget {
  final bool useScaffold;
  const LoginEmailGoogle({ this.useScaffold = true, super.key, this.onEmailSignIn, this.onGoogleSignIn });

  final void Function(String email)? onEmailSignIn;
  final VoidCallback? onGoogleSignIn;

  @override
  State<LoginEmailGoogle> createState() => _Login01State();
}

class _Login01State extends State<LoginEmailGoogle> {
  final _emailCtrl = TextEditingController();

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
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: primary,
                    borderRadius: BorderRadius.circular(AppColors.radiusMd),
                  ),
                  child: Icon(Icons.grid_view_rounded, size: 22, color: primaryFg),
                ),
                const SizedBox(height: 20),

                // Title
                Text(
                  'Welcome back',
                  style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  'Sign in to your account to continue',
                  style: GoogleFonts.inter(fontSize: 14, color: muted),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // Email field
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  style: GoogleFonts.inter(fontSize: 14, color: fg),
                  decoration: _inputDeco('you@example.com', inputFill, muted, border, fg),
                ),
                const SizedBox(height: 16),

                // Continue button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => widget.onEmailSignIn?.call(_emailCtrl.text),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: primaryFg,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Continue with Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
                const SizedBox(height: 16),

                // Divider
                Row(children: [
                  Expanded(child: Divider(color: border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text('or', style: GoogleFonts.inter(fontSize: 12, color: muted)),
                  ),
                  Expanded(child: Divider(color: border)),
                ]),
                const SizedBox(height: 16),

                // Google button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: widget.onGoogleSignIn,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: fg,
                      side: BorderSide(color: border),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _GoogleIcon(),
                        const SizedBox(width: 8),
                        Text('Continue with Google', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // Sign up link
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text("Don't have an account? ", style: GoogleFonts.inter(fontSize: 13, color: muted)),
                  GestureDetector(
                    onTap: () {},
                    child: Text('Sign up', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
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

  InputDecoration _inputDeco(String hint, Color fill, Color muted, Color border, Color fg) =>
      InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
        filled: true,
        fillColor: fill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
      );
}

class _GoogleIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 18,
      height: 18,
      child: CustomPaint(painter: _GoogleIconPainter()),
    );
  }
}

class _GoogleIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2;
    final paint = Paint()..style = PaintingStyle.fill;

    // Simplified Google G colors
    paint.color = AppColors.chartBlue;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r), -1.5708, 3.1416, true, paint);
    paint.color = AppColors.chartGreen;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r), 1.5708, 1.5708, true, paint);
    paint.color = AppColors.chartAmber;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r), 3.1416, 0.7854, true, paint);
    paint.color = AppColors.chartRed;
    canvas.drawArc(Rect.fromCircle(center: Offset(cx, cy), radius: r), 3.9270, 0.7854, true, paint);

    // White center
    paint.color = Colors.white;
    canvas.drawCircle(Offset(cx, cy), r * 0.55, paint);

    // Blue bar
    paint.color = AppColors.chartBlue;
    canvas.drawRect(
      Rect.fromLTWH(cx, cy - r * 0.12, r, r * 0.24),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
