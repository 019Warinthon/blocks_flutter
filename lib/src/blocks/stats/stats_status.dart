import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-06: Stats with Status
///
/// Metric cards with a colored status dot indicator (online/warning/error/offline).
/// Web source: blocks.so/stats-06
class StatsStatus extends StatelessWidget {
  const StatsStatus({super.key});

  static const _items = [
    _StatItem(label: 'API Uptime', value: '99.98%', sub: 'Last 30 days', status: _Status.success, statusLabel: 'Operational'),
    _StatItem(label: 'Error Rate', value: '0.04%', sub: 'Last 24 hours', status: _Status.success, statusLabel: 'Normal'),
    _StatItem(label: 'Avg. Latency', value: '142ms', sub: 'p95 response time', status: _Status.warning, statusLabel: 'Elevated'),
    _StatItem(label: 'Queue Depth', value: '1,482', sub: 'Pending jobs', status: _Status.error, statusLabel: 'Critical'),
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
          childAspectRatio: cols == 1 ? 2.6 : (cols == 2 ? 1.7 : 1.5),
        ),
        itemCount: _items.length,
        itemBuilder: (_, i) {
          final item = _items[i];
          final (dotColor, badgeBg, badgeFg) = _resolveStatus(item.status);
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
                      style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: muted),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Container(width: 6, height: 6, decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle)),
                      const SizedBox(width: 5),
                      Text(item.statusLabel, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: badgeFg)),
                    ]),
                  ),
                ]),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(item.value, style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5)),
                ),
                const SizedBox(height: 4),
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

  (Color dot, Color bg, Color fg) _resolveStatus(_Status s) => switch (s) {
        _Status.success => (AppColors.success, AppColors.successBackground, AppColors.successForeground),
        _Status.warning => (AppColors.warning, AppColors.warningBackground, AppColors.warningForeground),
        _Status.error => (AppColors.destructiveLight, AppColors.destructiveLight.withValues(alpha: 0.1), AppColors.destructiveLight),
        _Status.offline => (AppColors.mutedForegroundLight, AppColors.mutedLight, AppColors.mutedForegroundLight),
      };
}

enum _Status { success, warning, error, offline }

class _StatItem {
  const _StatItem({required this.label, required this.value, required this.sub, required this.status, required this.statusLabel});
  final String label;
  final String value;
  final String sub;
  final _Status status;
  final String statusLabel;
}
