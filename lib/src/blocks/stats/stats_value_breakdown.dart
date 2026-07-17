import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-15: Stats with Value Breakdown
///
/// A summary card with a donut-style split bar and itemized value list.
/// Web source: blocks.so/stats-15
class StatsValueBreakdown extends StatelessWidget {
  const StatsValueBreakdown({super.key});

  static const _items = [
    _Item(label: 'Subscription Revenue', value: r'$28,400', percent: 0.61, color: AppColors.chartIndigo),
    _Item(label: 'One-time Purchases', value: r'$11,230', percent: 0.24, color: AppColors.chartCyan),
    _Item(label: 'Add-ons & Upsells', value: r'$5,140', percent: 0.11, color: AppColors.chartAmber),
    _Item(label: 'Refunds', value: r'-$1,860', percent: 0.04, color: AppColors.chartRed),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: border),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title
          Text('Revenue Breakdown', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
          const SizedBox(height: 4),
          Text('Total net revenue for March 2025', style: GoogleFonts.inter(fontSize: 14, color: muted)),
          const SizedBox(height: 20),

          // Total
          Text(r'$42,910', style: GoogleFonts.inter(fontSize: 36, fontWeight: FontWeight.w700, color: fg, letterSpacing: -1)),
          const SizedBox(height: 4),
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              decoration: BoxDecoration(color: AppColors.successBackground, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
              child: Text('+22.4%', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.successForeground)),
            ),
            const SizedBox(width: 6),
            Text('vs last month', style: GoogleFonts.inter(fontSize: 12, color: muted)),
          ]),
          const SizedBox(height: 20),

          // Stacked bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppColors.radiusFull),
            child: SizedBox(
              height: 12,
              child: Row(
                children: _items.map((item) {
                  return Expanded(
                    flex: (item.percent * 100).round(),
                    child: Container(color: item.color),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Items list
          Divider(color: border, height: 1),
          ...List.generate(_items.length, (i) {
            final item = _items[i];
            return Column(children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Row(children: [
                  Container(
                    width: 10, height: 10,
                    decoration: BoxDecoration(color: item.color, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 10),
                  Expanded(child: Text(item.label, style: GoogleFonts.inter(fontSize: 14, color: fg, fontWeight: FontWeight.w500))),
                  const SizedBox(width: 8),
                  Text(
                    '${(item.percent * 100).toInt()}%',
                    style: GoogleFonts.inter(fontSize: 13, color: muted),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    item.value,
                    style: GoogleFonts.inter(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: item.value.startsWith('-') ? AppColors.destructiveLight : fg,
                    ),
                  ),
                ]),
              ),
              if (i < _items.length - 1) Divider(color: border, height: 1),
            ]);
          }),
        ],
      ),
    );
  }
}

class _Item {
  const _Item({required this.label, required this.value, required this.percent, required this.color});
  final String label;
  final String value;
  final double percent;
  final Color color;
}
