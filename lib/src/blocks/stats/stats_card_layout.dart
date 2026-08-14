import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Stats-03: Stats with Card Layout
///
/// Each metric is in its own elevated card with icon background.
/// Web source: blocks.so/stats-03
class StatsCardLayout extends StatelessWidget {
  const StatsCardLayout({super.key});

  static const _items = [
    _StatItem(
      label: 'Total Revenue',
      value: r'$45,231.89',
      sub: '+20.1% from last month',
      icon: Icons.attach_money_rounded,
      color: AppColors.chartIndigo,
    ),
    _StatItem(
      label: 'New Customers',
      value: '+2,350',
      sub: '+180.1% from last month',
      icon: Icons.person_add_alt_1_rounded,
      color: AppColors.chartCyan,
    ),
    _StatItem(
      label: 'Orders',
      value: '+12,234',
      sub: '+19% from last month',
      icon: Icons.shopping_bag_outlined,
      color: AppColors.chartAmber,
    ),
    _StatItem(
      label: 'Active Sessions',
      value: '+573',
      sub: 'Right now',
      icon: Icons.bolt_rounded,
      color: AppColors.chartGreen,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark
        ? AppColors.mutedForegroundDark
        : AppColors.mutedForegroundLight;

    return LayoutBuilder(
      builder: (context, constraints) {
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
            childAspectRatio: cols == 1 ? 2.8 : (cols == 2 ? 1.8 : 1.5),
          ),
          itemCount: _items.length,
          itemBuilder: (_, i) {
            final item = _items[i];
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(AppColors.radiusXl),
                border: Border.all(color: border),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppColors.radiusMd),
                    ),
                    child: Icon(item.icon, size: 20, color: item.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item.label,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: muted,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            item.value,
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: fg,
                              letterSpacing: -0.4,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          item.sub,
                          style: GoogleFonts.inter(fontSize: 11, color: muted),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

class _StatItem {
  const _StatItem({
    required this.label,
    required this.value,
    required this.sub,
    required this.icon,
    required this.color,
  });
  final String label;
  final String value;
  final String sub;
  final IconData icon;
  final Color color;
}
