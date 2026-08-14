import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-09: Stats with Progress Bars
///
/// Metric cards with a horizontal linear progress bar beneath the value.
/// Web source: blocks.so/stats-09
class StatsProgress extends StatelessWidget {
  const StatsProgress({super.key});

  static const _items = [
    _StatItem(label: 'Onboarding', value: '64%', percent: 0.64, color: AppColors.chartIndigo, sub: '640 of 1,000 users'),
    _StatItem(label: 'Profile Setup', value: '82%', percent: 0.82, color: AppColors.chartGreen, sub: '820 of 1,000 users'),
    _StatItem(label: 'Integration', value: '45%', percent: 0.45, color: AppColors.chartAmber, sub: '450 of 1,000 users'),
    _StatItem(label: 'Verified Email', value: '91%', percent: 0.91, color: AppColors.chartCyan, sub: '910 of 1,000 users'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final trackColor = isDark ? AppColors.secondaryDark : AppColors.borderLight;

    return LayoutBuilder(builder: (context, constraints) {
      final cols = constraints.maxWidth < 480 ? 1 : constraints.maxWidth < 860 ? 2 : 4;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cols,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: cols == 1 ? 2.8 : (cols == 2 ? 1.8 : 1.6),
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          return Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Expanded(
                    child: Text(
                      item.label,
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(item.value, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w700, color: fg)),
                ]),
                const SizedBox(height: 8),
                // Progress bar
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppColors.radiusFull),
                  child: LinearProgressIndicator(
                    value: item.percent,
                    backgroundColor: trackColor,
                    valueColor: AlwaysStoppedAnimation(item.color),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item.sub,
                  style: GoogleFonts.inter(fontSize: 11, color: muted),
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          );
        },
      );
    });
  }
}

class _StatItem {
  const _StatItem({required this.label, required this.value, required this.percent, required this.color, required this.sub});
  final String label;
  final String value;
  final double percent;
  final Color color;
  final String sub;
}
