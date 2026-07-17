import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-11: Stats Dashboard + Progress Bars
///
/// Full-width dashboard card with header summary and multiple metric rows with progress bars.
/// Web source: blocks.so/stats-11
class StatsDashboard extends StatelessWidget {
  const StatsDashboard({super.key});

  static const _metrics = [
    _Metric(label: 'United States', value: r'$8,200', percent: 0.82, color: AppColors.chartIndigo),
    _Metric(label: 'United Kingdom', value: r'$3,480', percent: 0.52, color: AppColors.chartCyan),
    _Metric(label: 'Germany', value: r'$2,910', percent: 0.44, color: AppColors.chartAmber),
    _Metric(label: 'France', value: r'$1,750', percent: 0.28, color: AppColors.chartGreen),
    _Metric(label: 'Others', value: r'$1,220', percent: 0.18, color: AppColors.chartNeutral),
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Revenue by Region', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
              const SizedBox(height: 4),
              Text('Revenue breakdown across top markets this month.',
                  style: GoogleFonts.inter(fontSize: 14, color: muted)),
            ]),
          ),
          Divider(color: border, height: 1),

          // Summary row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(children: [
              _SummaryChip(label: 'Total', value: r'$17,560', fg: fg, muted: muted),
              const SizedBox(width: 24),
              _SummaryChip(label: 'Growth', value: '+12.4%', fg: AppColors.success, muted: muted),
              const SizedBox(width: 24),
              _SummaryChip(label: 'Markets', value: '5', fg: fg, muted: muted),
            ]),
          ),

          // Metrics list
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              children: _metrics.map((m) => Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(m.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                    Text(m.value, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
                  ]),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppColors.radiusFull),
                    child: LinearProgressIndicator(
                      value: m.percent,
                      backgroundColor: trackColor,
                      valueColor: AlwaysStoppedAnimation(m.color),
                      minHeight: 6,
                    ),
                  ),
                ]),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({required this.label, required this.value, required this.fg, required this.muted});
  final String label;
  final String value;
  final Color fg;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: GoogleFonts.inter(fontSize: 12, color: muted)),
      Text(value, style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: fg)),
    ]);
  }
}

class _Metric {
  const _Metric({required this.label, required this.value, required this.percent, required this.color});
  final String label;
  final String value;
  final double percent;
  final Color color;
}
