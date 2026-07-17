import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-04: Stats with Badges
///
/// Metric cards where the trend % is shown as a pill badge.
/// Web source: blocks.so/stats-04
class StatsBadges extends StatelessWidget {
  const StatsBadges({super.key});

  static const _items = [
    _StatItem(label: 'Gross Revenue', value: r'$89,432', change: '+12.5%', isPositive: true),
    _StatItem(label: 'Net Revenue', value: r'$61,204', change: '+8.2%', isPositive: true),
    _StatItem(label: 'Expenses', value: r'$28,228', change: '+4.1%', isPositive: false),
    _StatItem(label: 'Net Profit', value: r'$32,976', change: '+18.6%', isPositive: true),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;

    return LayoutBuilder(builder: (context, constraints) {
      final cols = constraints.maxWidth < 480 ? 1 : constraints.maxWidth < 860 ? 2 : 4;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cols,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: cols == 1 ? 3.5 : 2.0,
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          final trendBg = item.isPositive ? AppColors.successBackground : AppColors.destructiveLight.withValues(alpha: 0.1);
          final trendFg = item.isPositive ? AppColors.successForeground : AppColors.destructiveLight;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text(item.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: muted)),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: trendBg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                    child: Text(item.change, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: trendFg)),
                  ),
                ]),
                Text(item.value, style: GoogleFonts.inter(fontSize: 26, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5)),
                Text('vs previous period', style: GoogleFonts.inter(fontSize: 12, color: muted)),
              ],
            ),
          );
        },
      );
    });
  }
}

class _StatItem {
  const _StatItem({required this.label, required this.value, required this.change, required this.isPositive});
  final String label;
  final String value;
  final String change;
  final bool isPositive;
}
