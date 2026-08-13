import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-07: Success / All Done Screen
///
/// Final onboarding completion screen with confetti-style celebration
/// and quick-action shortcut buttons.
/// Web source: blocks.so/onboarding-07
class OnboardingDeployPipeline extends StatefulWidget {
  final bool useScaffold;
  const OnboardingDeployPipeline({ this.useScaffold = true, super.key, this.onGoToDashboard, this.userName = 'there' });

  final VoidCallback? onGoToDashboard;
  final String userName;

  @override
  State<OnboardingDeployPipeline> createState() => _Onboarding07State();
}

class _Onboarding07State extends State<OnboardingDeployPipeline> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scaleAnim;
  late final Animation<double> _fadeAnim;

  static const _quickActions = [
    _Action(icon: Icons.add_box_rounded, label: 'Create project', color: AppColors.chartIndigo),
    _Action(icon: Icons.person_add_alt_1_rounded, label: 'Invite team', color: AppColors.chartCyan),
    _Action(icon: Icons.settings_rounded, label: 'Settings', color: AppColors.chartAmber),
    _Action(icon: Icons.book_rounded, label: 'Read docs', color: AppColors.chartGreen),
  ];

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 600));
    _scaleAnim = CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut);
    _fadeAnim = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    final bodyContent = SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              // Animated success icon
              ScaleTransition(
                scale: _scaleAnim,
                child: FadeTransition(
                  opacity: _fadeAnim,
                  child: Container(
                    width: 96, height: 96,
                    decoration: BoxDecoration(
                      color: AppColors.successBackground,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check_rounded, size: 52, color: AppColors.success),
                  ),
                ),
              ),
              const SizedBox(height: 28),

              FadeTransition(
                opacity: _fadeAnim,
                child: Column(children: [
                  Text(
                    'You\'re all set, ${widget.userName}! 🎉',
                    style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Your workspace is ready. Here are a few things\nyou can do to get started.',
                    style: GoogleFonts.inter(fontSize: 15, color: muted, height: 1.6),
                    textAlign: TextAlign.center,
                  ),
                ]),
              ),
              const SizedBox(height: 36),

              // Quick action grid
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 2.0,
                children: _quickActions.map((a) => Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(AppColors.radiusXl),
                    border: Border.all(color: border),
                  ),
                  child: Row(children: [
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: a.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(a.icon, size: 18, color: a.color),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(a.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
                    ),
                  ]),
                )).toList(),
              ),
              const SizedBox(height: 28),

              // Completion checklist
              Container(
                decoration: BoxDecoration(
                  color: cardBg,
                  borderRadius: BorderRadius.circular(AppColors.radiusXl),
                  border: Border.all(color: border),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Setup complete', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: fg)),
                    const SizedBox(height: 12),
                    ...[
                      'Created your account',
                      'Set up your profile',
                      'Invited your team',
                      'Chose your plan',
                    ].map((item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Row(children: [
                        Container(
                          width: 20, height: 20,
                          decoration: BoxDecoration(color: AppColors.successBackground, shape: BoxShape.circle),
                          child: const Icon(Icons.check_rounded, size: 13, color: AppColors.success),
                        ),
                        const SizedBox(width: 10),
                        Text(item, style: GoogleFonts.inter(fontSize: 14, color: fg)),
                      ]),
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: widget.onGoToDashboard,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('Go to dashboard', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward_rounded, size: 17),
                  ]),
                ),
              ),
            ],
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

class _Action {
  const _Action({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;
}
