import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-01: Stats with Trending
///
/// 4 metric cards in a responsive grid — each with a value, label,
/// and a trending indicator showing % change vs previous period.
/// Web source: blocks.so/stats-01
class StatsTrending extends StatelessWidget {
  const StatsTrending({super.key});

  static const _items = [
    _StatItem(
      label: 'Total Revenue',
      value: r'$45,231.89',
      change: '+20.1%',
      isPositive: true,
      detail: 'from last month',
      icon: Icons.trending_up_rounded,
    ),
    _StatItem(
      label: 'Subscriptions',
      value: '+2,350',
      change: '+180.1%',
      isPositive: true,
      detail: 'from last month',
      icon: Icons.person_add_alt_1_rounded,
    ),
    _StatItem(
      label: 'Sales',
      value: '+12,234',
      change: '+19%',
      isPositive: true,
      detail: 'from last month',
      icon: Icons.receipt_long_rounded,
    ),
    _StatItem(
      label: 'Active Now',
      value: '+573',
      change: '-3.2%',
      isPositive: false,
      detail: 'since last hour',
      icon: Icons.people_alt_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    return LayoutBuilder(
      builder: (context, constraints) {
        // 1 column on narrow, 2 on medium, 4 on wide
        final cols = constraints.maxWidth < 480
            ? 1
            : constraints.maxWidth < 860
                ? 2
                : 4;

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
          itemBuilder: (_, i) => _StatCard(
            item: _items[i],
            cardBg: cardBg,
            fg: fg,
            muted: muted,
            border: border,
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.item,
    required this.cardBg,
    required this.fg,
    required this.muted,
    required this.border,
  });

  final _StatItem item;
  final Color cardBg;
  final Color fg;
  final Color muted;
  final Color border;

  @override
  Widget build(BuildContext context) {
    final trendColor = item.isPositive ? AppColors.success : AppColors.destructiveLight;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Header: label + icon
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  item.label,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: muted,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(item.icon, size: 18, color: muted),
            ],
          ),

          // Value
          Text(
            item.value,
            style: GoogleFonts.inter(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: fg,
              letterSpacing: -0.5,
            ),
          ),

          // Trending badge + detail
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: item.isPositive
                      ? AppColors.successBackground
                      : AppColors.destructiveLight.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppColors.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      item.isPositive
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      size: 11,
                      color: trendColor,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      item.change,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: trendColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  item.detail,
                  style: GoogleFonts.inter(fontSize: 12, color: muted),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatItem {
  const _StatItem({
    required this.label,
    required this.value,
    required this.change,
    required this.isPositive,
    required this.detail,
    required this.icon,
  });

  final String label;
  final String value;
  final String change;
  final bool isPositive;
  final String detail;
  final IconData icon;
}
