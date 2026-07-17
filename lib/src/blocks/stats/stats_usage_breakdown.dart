import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-14: Stats with Usage Breakdown
///
/// A two-column layout: left = headline metric, right = breakdown list with mini bars.
/// Web source: blocks.so/stats-14
class StatsUsageBreakdown extends StatelessWidget {
  const StatsUsageBreakdown({super.key});

  static const _rows = [
    _Row(label: 'Direct', value: r'$12,450', percent: 0.72, color: AppColors.chartIndigo),
    _Row(label: 'Organic Search', value: r'$8,230', percent: 0.54, color: AppColors.chartCyan),
    _Row(label: 'Referral', value: r'$5,100', percent: 0.38, color: AppColors.chartAmber),
    _Row(label: 'Social Media', value: r'$3,640', percent: 0.26, color: AppColors.chartGreen),
    _Row(label: 'Email', value: r'$1,890', percent: 0.14, color: AppColors.chartPurple),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final trackColor = isDark ? AppColors.secondaryDark : AppColors.borderLight;

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: border),
      ),
      child: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 600;
        if (isWide) {
          return IntrinsicHeight(
            child: Row(children: [
              // Left: headline
              SizedBox(
                width: 200,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text('Revenue by Channel', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
                    const SizedBox(height: 8),
                    Text(r'$31,310', style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w700, color: fg, letterSpacing: -1)),
                    const SizedBox(height: 4),
                    Text('+18.2% from last month', style: GoogleFonts.inter(fontSize: 12, color: AppColors.successForeground, fontWeight: FontWeight.w500)),
                  ]),
                ),
              ),
              VerticalDivider(color: border, width: 1, thickness: 1),
              // Right: breakdown
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: _rows.map((r) => Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: _BreakdownRow(row: r, fg: fg, muted: muted, trackColor: trackColor),
                    )).toList(),
                  ),
                ),
              ),
            ]),
          );
        }
        // Narrow: stacked
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Revenue by Channel', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
            const SizedBox(height: 4),
            Text(r'$31,310', style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5)),
            const SizedBox(height: 16),
            ..._rows.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: _BreakdownRow(row: r, fg: fg, muted: muted, trackColor: trackColor),
            )),
          ]),
        );
      }),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  const _BreakdownRow({required this.row, required this.fg, required this.muted, required this.trackColor});
  final _Row row;
  final Color fg;
  final Color muted;
  final Color trackColor;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Row(children: [
          Container(width: 8, height: 8, decoration: BoxDecoration(color: row.color, shape: BoxShape.circle)),
          const SizedBox(width: 8),
          Text(row.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
        ]),
        Text(row.value, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg)),
      ]),
      const SizedBox(height: 6),
      ClipRRect(
        borderRadius: BorderRadius.circular(AppColors.radiusFull),
        child: LinearProgressIndicator(
          value: row.percent,
          backgroundColor: trackColor,
          valueColor: AlwaysStoppedAnimation(row.color),
          minHeight: 5,
        ),
      ),
    ]);
  }
}

class _Row {
  const _Row({required this.label, required this.value, required this.percent, required this.color});
  final String label;
  final String value;
  final double percent;
  final Color color;
}
