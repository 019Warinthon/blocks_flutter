import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-04: Social Buttons only
///
/// Social-only sign-in with Google, GitHub, Apple, and Microsoft.
/// Web source: blocks.so/login-04
class LoginSocialButtons extends StatelessWidget {
  final bool useScaffold;
  const LoginSocialButtons({ this.useScaffold = true, super.key,
    this.onGoogle,
    this.onGitHub,
    this.onApple,
    this.onMicrosoft, });

  final VoidCallback? onGoogle;
  final VoidCallback? onGitHub;
  final VoidCallback? onApple;
  final VoidCallback? onMicrosoft;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

    final socials = [
      _Social(
        icon: Icons.g_mobiledata_rounded,
        iconColor: AppColors.chartBlue,
        label: 'Continue with Google',
        onTap: onGoogle,
      ),
      _Social(
        icon: Icons.code_rounded,
        iconColor: isDark ? Colors.white : AppColors.foregroundLight,
        label: 'Continue with GitHub',
        onTap: onGitHub,
      ),
      _Social(
        icon: Icons.apple_rounded,
        iconColor: isDark ? Colors.white : Colors.black,
        label: 'Continue with Apple',
        onTap: onApple,
      ),
      _Social(
        icon: Icons.window_rounded,
        iconColor: const Color(0xFF00A4EF),
        label: 'Continue with Microsoft',
        onTap: onMicrosoft,
      ),
    ];

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 360),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 40, height: 40,
                  decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  child: Icon(Icons.grid_view_rounded, size: 22, color: primaryFg),
                ),
                const SizedBox(height: 20),
                Text('Create an account', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg)),
                const SizedBox(height: 8),
                Text('Choose your preferred sign-in method',
                    style: GoogleFonts.inter(fontSize: 14, color: muted), textAlign: TextAlign.center),
                const SizedBox(height: 32),

                ...socials.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: s.onTap,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: fg,
                        side: BorderSide(color: border),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(s.icon, size: 20, color: s.iconColor),
                        const SizedBox(width: 10),
                        Text(s.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                      ]),
                    ),
                  ),
                )),

                const SizedBox(height: 8),
                Divider(color: border),
                const SizedBox(height: 16),

                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: GoogleFonts.inter(fontSize: 12, color: muted),
                    children: [
                      const TextSpan(text: 'By continuing, you agree to our '),
                      TextSpan(text: 'Terms of Service', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
                      const TextSpan(text: ' and '),
                      TextSpan(text: 'Privacy Policy', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
                      const TextSpan(text: '.'),
                    ],
                  ),
                ),
              ],
            ),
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

class _Social {
  const _Social({required this.icon, required this.iconColor, required this.label, this.onTap});
  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback? onTap;
}
