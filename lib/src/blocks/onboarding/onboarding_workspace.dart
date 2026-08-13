import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-02: Multi-Step Slider
///
/// 3-step paginated onboarding with illustrations, dots indicator, and Next/Skip buttons.
/// Web source: blocks.so/onboarding-02
class OnboardingWorkspace extends StatefulWidget {
  final bool useScaffold;
  const OnboardingWorkspace({ this.useScaffold = true, super.key, this.onFinish, this.onSkip });

  final VoidCallback? onFinish;
  final VoidCallback? onSkip;

  @override
  State<OnboardingWorkspace> createState() => _Onboarding02State();
}

class _Onboarding02State extends State<OnboardingWorkspace> {
  final _controller = PageController();
  int _page = 0;

  static const _steps = [
    _Step(icon: Icons.bolt_rounded, color: AppColors.chartIndigo, title: 'Ship faster', body: 'Ready-made UI blocks let you build beautiful screens in minutes, not days.'),
    _Step(icon: Icons.palette_rounded, color: AppColors.chartCyan, title: 'Design system', body: 'A consistent, polished design system that looks great across light and dark mode.'),
    _Step(icon: Icons.devices_rounded, color: AppColors.chartAmber, title: 'Works everywhere', body: 'Fully responsive blocks that adapt to any screen size — mobile, tablet, and desktop.'),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_page < _steps.length - 1) {
      _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeInOut);
    } else {
      widget.onFinish?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    final bodyContent = SafeArea(
        child: Column(
          children: [
            // Skip button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: widget.onSkip,
                child: Text('Skip', style: GoogleFonts.inter(fontSize: 14, color: muted)),
              ),
            ),

            // Pages
            Expanded(
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                itemCount: _steps.length,
                itemBuilder: (_, i) {
                  final step = _steps[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Illustration
                        Container(
                          width: 140,
                          height: 140,
                          decoration: BoxDecoration(
                            color: step.color.withValues(alpha: 0.1),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(step.icon, size: 64, color: step.color),
                        ),
                        const SizedBox(height: 40),
                        Text(step.title,
                            style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5),
                            textAlign: TextAlign.center),
                        const SizedBox(height: 14),
                        Text(step.body,
                            style: GoogleFonts.inter(fontSize: 16, color: muted, height: 1.6),
                            textAlign: TextAlign.center),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Dots
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(_steps.length, (i) {
                final isActive = i == _page;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  width: isActive ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: isActive ? primary : secondary,
                    borderRadius: BorderRadius.circular(AppColors.radiusFull),
                  ),
                );
              }),
            ),
            const SizedBox(height: 32),

            // Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _next,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text(
                    _page == _steps.length - 1 ? 'Get started' : 'Next',
                    style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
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

class _Step {
  const _Step({required this.icon, required this.color, required this.title, required this.body});
  final IconData icon;
  final Color color;
  final String title;
  final String body;
}
