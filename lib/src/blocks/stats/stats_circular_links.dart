import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math' as math;
import '../../theme/app_colors.dart';

/// Stats-08: Stats Circular Progress + Links
///
/// Circular progress cards with a view-details link below each metric.
/// Web source: blocks.so/stats-08
class StatsCircularLinks extends StatelessWidget {
  const StatsCircularLinks({super.key, this.onView});

  final void Function(String label)? onView;

  static const _items = [
    _StatItem(label: 'Completion Rate', value: '84%', percent: 0.84, color: AppColors.chartIndigo, link: 'View tasks'),
    _StatItem(label: 'Customer Score', value: '91%', percent: 0.91, color: AppColors.chartGreen, link: 'View feedback'),
    _StatItem(label: 'Bug Fix Rate', value: '67%', percent: 0.67, color: AppColors.chartAmber, link: 'View issues'),
    _StatItem(label: 'Deploy Success', value: '96%', percent: 0.96, color: AppColors.chartCyan, link: 'View deploys'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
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
          childAspectRatio: 0.85,
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 76,
                  height: 76,
                  child: CustomPaint(
                    painter: _CircPainter(percent: item.percent, color: item.color, trackColor: trackColor),
                    child: Center(
                      child: Text(item.value, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: fg)),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Text(item.label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted), textAlign: TextAlign.center),
                const SizedBox(height: 8),
                GestureDetector(
                  onTap: () => onView?.call(item.label),
                  child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(item.link, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: primary)),
                    const SizedBox(width: 3),
                    Icon(Icons.arrow_forward_rounded, size: 12, color: primary),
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

class _CircPainter extends CustomPainter {
  const _CircPainter({required this.percent, required this.color, required this.trackColor});
  final double percent;
  final Color color;
  final Color trackColor;

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 5;
    const sw = 7.0;
    final p = Paint()..style = PaintingStyle.stroke..strokeWidth = sw..strokeCap = StrokeCap.round;
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), 0, 2 * math.pi, false, p..color = trackColor);
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -math.pi / 2, 2 * math.pi * percent, false, p..color = color);
  }

  @override
  bool shouldRepaint(covariant _CircPainter old) => old.percent != percent;
}

class _StatItem {
  const _StatItem({required this.label, required this.value, required this.percent, required this.color, required this.link});
  final String label;
  final String value;
  final double percent;
  final Color color;
  final String link;
}
