import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-12: Stats Usage Dashboard
///
/// Plan usage dashboard with storage, API calls, team members, and bandwidth meters.
/// Web source: blocks.so/stats-12
class StatsUsageDashboard extends StatelessWidget {
  const StatsUsageDashboard({super.key, this.onUpgrade});

  final VoidCallback? onUpgrade;

  static const _usages = [
    _Usage(label: 'Storage', used: 18.4, total: 50.0, unit: 'GB', color: AppColors.chartIndigo, icon: Icons.storage_rounded),
    _Usage(label: 'API Calls', used: 84200, total: 100000, unit: '', color: AppColors.chartCyan, icon: Icons.api_rounded),
    _Usage(label: 'Team Members', used: 7, total: 10, unit: '', color: AppColors.chartAmber, icon: Icons.people_alt_rounded),
    _Usage(label: 'Bandwidth', used: 3.2, total: 10.0, unit: 'TB', color: AppColors.chartGreen, icon: Icons.wifi_rounded),
  ];

  String _fmt(double v, String unit) {
    if (unit.isEmpty) return v >= 1000 ? '${(v / 1000).toStringAsFixed(0)}k' : v.toInt().toString();
    return '${v % 1 == 0 ? v.toInt() : v} $unit';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final trackColor = isDark ? AppColors.secondaryDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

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
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Plan Usage', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
                const SizedBox(height: 4),
                Text('Pro Plan · Renews March 1, 2025', style: GoogleFonts.inter(fontSize: 13, color: muted)),
              ])),
              ElevatedButton(
                onPressed: onUpgrade,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Upgrade', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
              ),
            ]),
          ),
          Divider(color: border, height: 1),

          // Usage rows
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: _usages.map((u) {
                final pct = u.used / u.total;
                final isWarning = pct > 0.8;
                final barColor = isWarning ? AppColors.destructiveLight : u.color;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: Column(children: [
                    Row(children: [
                      Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(
                          color: u.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(u.icon, size: 16, color: u.color),
                      ),
                      const SizedBox(width: 12),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                          Text(u.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                          RichText(text: TextSpan(
                            style: GoogleFonts.inter(fontSize: 13, color: muted),
                            children: [
                              TextSpan(text: _fmt(u.used, u.unit), style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: fg)),
                              TextSpan(text: ' / ${_fmt(u.total, u.unit)}'),
                            ],
                          )),
                        ]),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppColors.radiusFull),
                          child: LinearProgressIndicator(
                            value: pct.clamp(0.0, 1.0),
                            backgroundColor: trackColor,
                            valueColor: AlwaysStoppedAnimation(barColor),
                            minHeight: 6,
                          ),
                        ),
                        if (isWarning) ...[
                          const SizedBox(height: 4),
                          Text('Approaching limit', style: GoogleFonts.inter(fontSize: 11, color: AppColors.destructiveLight)),
                        ],
                      ])),
                    ]),
                  ]),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Usage {
  const _Usage({required this.label, required this.used, required this.total, required this.unit, required this.color, required this.icon});
  final String label;
  final double used;
  final double total;
  final String unit;
  final Color color;
  final IconData icon;
}
