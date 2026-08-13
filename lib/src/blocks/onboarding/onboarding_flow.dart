import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-01: Simple Welcome Screen
///
/// Full-screen welcome with logo, title, description, and a single CTA button.
/// Web source: blocks.so/onboarding-01
class OnboardingFlow extends StatelessWidget {
  final bool useScaffold;
  const OnboardingFlow({ this.useScaffold = true, super.key, this.onGetStarted, this.onSignIn });

  final VoidCallback? onGetStarted;
  final VoidCallback? onSignIn;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

    final bodyContent = SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),

              // Logo
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(Icons.grid_view_rounded, size: 36, color: primaryFg),
              ),
              const SizedBox(height: 32),

              Text(
                'Welcome to Blocks',
                style: GoogleFonts.inter(
                  fontSize: 28, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Beautiful, ready-made Flutter UI blocks.\nBuild faster. Ship sooner.',
                style: GoogleFonts.inter(fontSize: 16, color: muted, height: 1.6),
                textAlign: TextAlign.center,
              ),

              const Spacer(flex: 3),

              // CTA
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onGetStarted,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text('Get started', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ),
              const SizedBox(height: 14),

              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Text('Already have an account? ', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                GestureDetector(
                  onTap: onSignIn,
                  child: Text('Sign in', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
                ),
              ]),
              const Spacer(),
            ],
          ),
        ),
      );
        return useScaffold
            ? Scaffold(
                backgroundColor: bg,
                body: bodyContent,
              )
            : bodyContent;
  }
}
