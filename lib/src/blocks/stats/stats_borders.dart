import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-02: Stats with Borders
///
/// 4 stats displayed in a horizontal row separated by vertical borders.
/// Clean minimal layout — no cards, just dividers between stats.
/// Web source: blocks.so/stats-02
class StatsBorders extends StatelessWidget {
  const StatsBorders({super.key});

  static const _items = [
    _StatItem(label: 'Total Revenue', value: r'$45,231.89', change: '+20.1% from last month', isPositive: true),
    _StatItem(label: 'Subscriptions', value: '+2,350', change: '+180.1% from last month', isPositive: true),
    _StatItem(label: 'Sales', value: '+12,234', change: '+19% from last month', isPositive: true),
    _StatItem(label: 'Active Now', value: '+573', change: '-3.2% since last hour', isPositive: false),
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
        final isNarrow = constraints.maxWidth < 600;

        if (isNarrow) {
          // Stack vertically with horizontal dividers
          return Container(
            decoration: BoxDecoration(
              color: cardBg,
              borderRadius: BorderRadius.circular(AppColors.radiusXl),
              border: Border.all(color: border),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (int i = 0; i < _items.length; i++) ...[
                  _StatRow(item: _items[i], fg: fg, muted: muted),
                  if (i < _items.length - 1) Divider(color: border, height: 1),
                ],
              ],
            ),
          );
        }

        // Wide: horizontal with vertical dividers
        return Container(
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            border: Border.all(color: border),
          ),
          child: IntrinsicHeight(
            child: Row(
              children: [
                for (int i = 0; i < _items.length; i++) ...[
                  Expanded(child: _StatCell(item: _items[i], fg: fg, muted: muted)),
                  if (i < _items.length - 1)
                    VerticalDivider(color: border, width: 1, thickness: 1),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Cell used in wide (horizontal) layout
class _StatCell extends StatelessWidget {
  const _StatCell({required this.item, required this.fg, required this.muted});
  final _StatItem item;
  final Color fg;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    final trendColor = item.isPositive ? AppColors.successForeground : AppColors.destructiveLight;

    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: muted)),
          const SizedBox(height: 8),
          Text(
            item.value,
            style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5),
          ),
          const SizedBox(height: 6),
          Text(
            item.change,
            style: GoogleFonts.inter(fontSize: 12, color: trendColor, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

/// Row used in narrow (vertical stack) layout
class _StatRow extends StatelessWidget {
  const _StatRow({required this.item, required this.fg, required this.muted});
  final _StatItem item;
  final Color fg;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    final trendColor = item.isPositive ? AppColors.successForeground : AppColors.destructiveLight;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(item.label, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: muted)),
            const SizedBox(height: 4),
            Text(item.change, style: GoogleFonts.inter(fontSize: 12, color: trendColor, fontWeight: FontWeight.w500)),
          ]),
          Text(item.value,
              style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.5)),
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
  });
  final String label;
  final String value;
  final String change;
  final bool isPositive;
}
