import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-05: Stats with Links
///
/// Metric cards with a "View all →" link at the bottom of each card.
/// Web source: blocks.so/stats-05
class StatsLinks extends StatelessWidget {
  const StatsLinks({super.key, this.onViewAll});

  final void Function(String label)? onViewAll;

  static const _items = [
    _StatItem(label: 'Total Users', value: '12,847', change: '+5.2%', isPositive: true, linkText: 'View all users'),
    _StatItem(label: 'Monthly Revenue', value: r'$8,320', change: '+14.8%', isPositive: true, linkText: 'View revenue'),
    _StatItem(label: 'Open Issues', value: '248', change: '-12.3%', isPositive: true, linkText: 'View issues'),
    _StatItem(label: 'Avg. Response', value: '1.4s', change: '+0.2s', isPositive: false, linkText: 'View metrics'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    return LayoutBuilder(builder: (context, constraints) {
      final cols = constraints.maxWidth < 480 ? 1 : constraints.maxWidth < 860 ? 2 : 4;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cols,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: cols == 1 ? 3.5 : 1.7,
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          final trendColor = item.isPositive ? AppColors.successForeground : AppColors.destructiveLight;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: muted)),
                const SizedBox(height: 8),
                Text(item.value, style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5)),
                const SizedBox(height: 4),
                Text(item.change, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: trendColor)),
                const Spacer(),
                Divider(color: border, height: 16),
                GestureDetector(
                  onTap: () => onViewAll?.call(item.label),
                  child: Row(children: [
                    Text(item.linkText, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: primary)),
                    const SizedBox(width: 4),
                    Icon(Icons.arrow_forward_rounded, size: 13, color: primary),
                  ]),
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
  const _StatItem({required this.label, required this.value, required this.change, required this.isPositive, required this.linkText});
  final String label;
  final String value;
  final String change;
  final bool isPositive;
  final String linkText;
}
