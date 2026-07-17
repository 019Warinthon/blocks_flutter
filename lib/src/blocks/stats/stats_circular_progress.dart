import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../../theme/app_colors.dart';

/// Stats-07: Stats with Circular Progress
///
/// Metric cards showing a circular progress arc around the value.
/// Web source: blocks.so/stats-07
class StatsCircularProgress extends StatelessWidget {
  const StatsCircularProgress({super.key});

  static const _items = [
    _StatItem(label: 'CPU Usage', value: '72%', percent: 0.72, color: AppColors.chartIndigo),
    _StatItem(label: 'Memory', value: '58%', percent: 0.58, color: AppColors.chartCyan),
    _StatItem(label: 'Storage', value: '89%', percent: 0.89, color: AppColors.chartAmber),
    _StatItem(label: 'Bandwidth', value: '41%', percent: 0.41, color: AppColors.chartGreen),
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
      final cols = constraints.maxWidth < 480 ? 2 : 4;
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: cols,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.95,
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Circular progress
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CustomPaint(
                    painter: _CircularProgressPainter(
                      percent: item.percent,
                      color: item.color,
                      trackColor: trackColor,
                    ),
                    child: Center(
                      child: Text(
                        item.value,
                        style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: fg),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(item.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: muted), textAlign: TextAlign.center),
              ],
            ),
          );
        },
      );
    });
  }
}

class _CircularProgressPainter extends CustomPainter {
  const _CircularProgressPainter({required this.percent, required this.color, required this.trackColor});
  final double percent;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;
    final r = size.width / 2 - 6;
    const strokeWidth = 8.0;
    const startAngle = -math.pi / 2;

    // Track
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      0, 2 * math.pi, false,
      Paint()..color = trackColor..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.round,
    );
    // Progress
    canvas.drawArc(
      Rect.fromCircle(center: Offset(cx, cy), radius: r),
      startAngle, 2 * math.pi * percent, false,
      Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _CircularProgressPainter old) =>
      old.percent != percent || old.color != color;
}

class _StatItem {
  const _StatItem({required this.label, required this.value, required this.percent, required this.color});
  final String label;
  final String value;
  final double percent;
  final Color color;
}
