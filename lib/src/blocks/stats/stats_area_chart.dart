import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-10: Stats with Area Chart (sparkline)
///
/// Metric cards with a mini sparkline area chart at the bottom.
/// Web source: blocks.so/stats-10
class StatsAreaChart extends StatelessWidget {
  const StatsAreaChart({super.key});

  // Normalized data points 0.0–1.0 for sparklines
  static const _items = [
    _StatItem(
      label: 'Revenue',
      value: r'$12,450',
      change: '+14.2%',
      isPositive: true,
      color: AppColors.chartIndigo,
      points: [0.4, 0.3, 0.5, 0.45, 0.6, 0.55, 0.7, 0.65, 0.8, 0.75, 0.9, 1.0],
    ),
    _StatItem(
      label: 'New Users',
      value: '3,842',
      change: '+8.7%',
      isPositive: true,
      color: AppColors.chartCyan,
      points: [0.5, 0.6, 0.55, 0.7, 0.65, 0.75, 0.7, 0.8, 0.75, 0.85, 0.8, 0.9],
    ),
    _StatItem(
      label: 'Churn Rate',
      value: '2.4%',
      change: '-0.8%',
      isPositive: true,
      color: AppColors.chartGreen,
      points: [0.9, 0.85, 0.8, 0.75, 0.7, 0.68, 0.65, 0.6, 0.55, 0.5, 0.45, 0.4],
    ),
    _StatItem(
      label: 'Support Tickets',
      value: '1,248',
      change: '+22.1%',
      isPositive: false,
      color: AppColors.chartAmber,
      points: [0.3, 0.4, 0.35, 0.5, 0.45, 0.55, 0.6, 0.7, 0.65, 0.8, 0.75, 0.9],
    ),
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
          childAspectRatio: cols == 1 ? 2.8 : 1.5,
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          final trendColor = item.isPositive ? AppColors.successForeground : AppColors.destructiveLight;
          return Container(
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(item.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: muted)),
                    const SizedBox(height: 4),
                    Text(item.value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.4)),
                    const SizedBox(height: 2),
                    Text(item.change, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: trendColor)),
                  ]),
                ),
                const Spacer(),
                // Sparkline area chart
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(AppColors.radiusXl),
                    bottomRight: Radius.circular(AppColors.radiusXl),
                  ),
                  child: SizedBox(
                    height: 50,
                    child: CustomPaint(
                      painter: _SparklinePainter(points: item.points, color: item.color),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      );
    });
  }
}

class _SparklinePainter extends CustomPainter {
  const _SparklinePainter({required this.points, required this.color});
  final List<double> points;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.isEmpty) return;
    final w = size.width;
    final h = size.height;
    final dx = w / (points.length - 1);

    final path = Path();
    path.moveTo(0, h * (1 - points[0]));
    for (int i = 1; i < points.length; i++) {
      final x = i * dx;
      final y = h * (1 - points[i]);
      final prevX = (i - 1) * dx;
      final prevY = h * (1 - points[i - 1]);
      final cpX = (prevX + x) / 2;
      path.cubicTo(cpX, prevY, cpX, y, x, y);
    }

    // Fill
    final fillPath = Path.from(path);
    fillPath.lineTo(w, h);
    fillPath.lineTo(0, h);
    fillPath.close();
    canvas.drawPath(
      fillPath,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [color.withValues(alpha: 0.25), color.withValues(alpha: 0.02)],
        ).createShader(Rect.fromLTWH(0, 0, w, h)),
    );

    // Line
    canvas.drawPath(path, Paint()..color = color..strokeWidth = 2..style = PaintingStyle.stroke..strokeCap = StrokeCap.round);
  }

  @override
  bool shouldRepaint(covariant _SparklinePainter old) => old.points != points;
}

class _StatItem {
  const _StatItem({required this.label, required this.value, required this.change, required this.isPositive, required this.color, required this.points});
  final String label;
  final String value;
  final String change;
  final bool isPositive;
  final Color color;
  final List<double> points;
}
