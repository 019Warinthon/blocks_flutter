import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-13: Stats with Segmented Progress
///
/// A single wide card showing a metric with a segmented (chunked) progress bar,
/// like showing subscription tiers or plan distribution.
/// Web source: blocks.so/stats-13
class StatsSegmented extends StatelessWidget {
  const StatsSegmented({super.key});

  static const _segments = [
    _Segment(label: 'Free', count: 4820, color: AppColors.mutedForegroundDark),
    _Segment(label: 'Starter', count: 2140, color: AppColors.chartIndigo),
    _Segment(label: 'Pro', count: 1380, color: AppColors.chartCyan),
    _Segment(label: 'Enterprise', count: 420, color: AppColors.chartAmber),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;

    final total = _segments.fold<int>(0, (sum, s) => sum + s.count);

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
          // Header
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('User Distribution', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
              const SizedBox(height: 4),
              Text('$total total users across all plans', style: GoogleFonts.inter(fontSize: 14, color: muted)),
            ]),
            Text(
              total >= 1000 ? '${(total / 1000).toStringAsFixed(1)}k' : '$total',
              style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5),
            ),
          ]),
          const SizedBox(height: 20),

          // Segmented bar
          ClipRRect(
            borderRadius: BorderRadius.circular(AppColors.radiusFull),
            child: SizedBox(
              height: 10,
              child: Row(
                children: _segments.map((s) {
                  final flex = (s.count / total * 100).round();
                  return Expanded(
                    flex: flex,
                    child: Container(color: s.color),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 20),

          // Legend
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: _segments.map((s) {
              final pct = (s.count / total * 100).toStringAsFixed(1);
              return Row(mainAxisSize: MainAxisSize.min, children: [
                Container(width: 10, height: 10, decoration: BoxDecoration(color: s.color, shape: BoxShape.circle)),
                const SizedBox(width: 6),
                Text(s.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
                const SizedBox(width: 4),
                Text('$pct%', style: GoogleFonts.inter(fontSize: 13, color: muted)),
                const SizedBox(width: 4),
                Text('(${_fmt(s.count)})', style: GoogleFonts.inter(fontSize: 13, color: muted)),
              ]);
            }).toList(),
          ),
        ],
      ),
    );
  }

  String _fmt(int v) => v >= 1000 ? '${(v / 1000).toStringAsFixed(1)}k' : '$v';
}

class _Segment {
  const _Segment({required this.label, required this.count, required this.color});
  final String label;
  final int count;
  final Color color;
}
