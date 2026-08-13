import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-06: Choose Plan Step
///
/// Plan selection step with 3 pricing tiers — Free, Pro, Enterprise.
/// Web source: blocks.so/onboarding-06
class OnboardingTimeline extends StatefulWidget {
  final bool useScaffold;
  const OnboardingTimeline({ this.useScaffold = true, super.key, this.onSelect });

  final void Function(String plan)? onSelect;

  @override
  State<OnboardingTimeline> createState() => _Onboarding06State();
}

class _Onboarding06State extends State<OnboardingTimeline> {
  String _selected = 'Pro';

  static const _plans = [
    _Plan(id: 'Free', price: r'$0', period: '/month', features: ['Up to 3 projects', '5 team members', '1 GB storage', 'Community support'], highlight: false),
    _Plan(id: 'Pro', price: r'$12', period: '/month', features: ['Unlimited projects', '25 team members', '50 GB storage', 'Priority support', 'Advanced analytics'], highlight: true),
    _Plan(id: 'Enterprise', price: 'Custom', period: '', features: ['Unlimited everything', 'Custom integrations', 'Dedicated support', 'SLA guarantee', 'SSO & audit logs'], highlight: false),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    final bodyContent = SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusFull), border: Border.all(color: border)),
                child: Text('Step 3 of 3', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
              ),
              const SizedBox(height: 24),

              Text('Choose your plan', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.4), textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text('Start free and upgrade anytime.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
              const SizedBox(height: 28),

              // Plan cards
              ..._plans.map((plan) {
                final isSelected = _selected == plan.id;
                final isHighlight = plan.highlight;
                return GestureDetector(
                  onTap: () => setState(() => _selected = plan.id),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: isSelected ? (isHighlight ? primary : cardBg) : cardBg,
                      borderRadius: BorderRadius.circular(AppColors.radiusXl),
                      border: Border.all(
                        color: isSelected ? primary : border,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Row(children: [
                              Text(plan.id, style: GoogleFonts.inter(
                                fontSize: 16, fontWeight: FontWeight.w600,
                                color: isSelected && isHighlight ? primaryFg : fg,
                              )),
                              if (isHighlight) ...[
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: isSelected ? primaryFg.withValues(alpha: 0.15) : AppColors.chartIndigo.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(AppColors.radiusFull),
                                  ),
                                  child: Text('Popular', style: GoogleFonts.inter(
                                    fontSize: 11, fontWeight: FontWeight.w600,
                                    color: isSelected ? primaryFg : AppColors.chartIndigo,
                                  )),
                                ),
                              ],
                            ]),
                          ])),
                          RichText(text: TextSpan(
                            style: GoogleFonts.inter(color: isSelected && isHighlight ? primaryFg : fg),
                            children: [
                              TextSpan(text: plan.price, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                              TextSpan(text: plan.period, style: GoogleFonts.inter(fontSize: 12, color: isSelected && isHighlight ? primaryFg.withValues(alpha: 0.7) : muted)),
                            ],
                          )),
                        ]),
                        const SizedBox(height: 12),
                        ...plan.features.map((f) => Padding(
                          padding: const EdgeInsets.only(bottom: 6),
                          child: Row(children: [
                            Icon(Icons.check_rounded, size: 15, color: isSelected && isHighlight ? primaryFg : AppColors.success),
                            const SizedBox(width: 8),
                            Text(f, style: GoogleFonts.inter(fontSize: 13, color: isSelected && isHighlight ? primaryFg.withValues(alpha: 0.85) : muted)),
                          ]),
                        )),
                      ],
                    ),
                  ),
                );
              }),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => widget.onSelect?.call(_selected),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text('Start with $_selected', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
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

class _Plan {
  const _Plan({required this.id, required this.price, required this.period, required this.features, required this.highlight});
  final String id;
  final String price;
  final String period;
  final List<String> features;
  final bool highlight;
}
