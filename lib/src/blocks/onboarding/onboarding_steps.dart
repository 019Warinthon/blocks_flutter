import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-03: Feature Highlights List
///
/// Welcome screen with a list of key feature highlights with icons.
/// Web source: blocks.so/onboarding-03
class OnboardingSteps extends StatelessWidget {
  final bool useScaffold;
  const OnboardingSteps({ this.useScaffold = true, super.key, this.onContinue });

  final VoidCallback? onContinue;

  static const _features = [
    _Feature(icon: Icons.bolt_rounded, color: AppColors.chartIndigo, title: 'Instant setup', body: 'Import the package and use blocks right away — no configuration needed.'),
    _Feature(icon: Icons.palette_rounded, color: AppColors.chartCyan, title: 'Beautiful by default', body: 'Every block ships with a polished design and smooth animations out of the box.'),
    _Feature(icon: Icons.nightlight_round_rounded, color: AppColors.chartAmber, title: 'Dark mode ready', body: 'Full light and dark mode support that adapts to the system theme automatically.'),
    _Feature(icon: Icons.devices_rounded, color: AppColors.chartGreen, title: 'Fully responsive', body: 'Layouts that adapt gracefully from small phones to large desktop screens.'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;

    final bodyContent = SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Header
              Container(
                width: 56, height: 56,
                decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(16)),
                child: Icon(Icons.grid_view_rounded, size: 28, color: primaryFg),
              ),
              const SizedBox(height: 24),
              Text('Everything you need', style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5)),
              const SizedBox(height: 8),
              Text("Here's what's included in Blocks.", style: GoogleFonts.inter(fontSize: 15, color: muted, height: 1.5)),
              const SizedBox(height: 32),

              // Features
              ...List.generate(_features.length, (i) {
                final f = _features[i];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 44, height: 44,
                        decoration: BoxDecoration(
                          color: f.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(f.icon, size: 22, color: f.color),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(f.title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: fg)),
                          const SizedBox(height: 3),
                          Text(f.body, style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5)),
                        ]),
                      ),
                    ],
                  ),
                );
              }),

              const SizedBox(height: 16),
              Divider(color: border),
              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onContinue,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text('Continue', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ),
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

class _Feature {
  const _Feature({required this.icon, required this.color, required this.title, required this.body});
  final IconData icon;
  final Color color;
  final String title;
  final String body;
}
