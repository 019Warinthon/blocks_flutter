import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Grid List - 03: Grid List with Icons
///
/// An icon-forward feature grid where each card prominently displays a large
/// icon, title, description, and an animated CTA link.
///
/// Web source: blocks.so/grid-list-03
class GridListIcons extends StatelessWidget {
  const GridListIcons({super.key});

  static const _items = [
    _FeatureItem(
      icon: Icons.flash_on_rounded,
      color: Color(0xFFF59E0B),
      title: 'Lightning Fast',
      description: 'Sub-millisecond rendering powered by Skia and Impeller graphics engines.',
      link: 'Explore performance →',
    ),
    _FeatureItem(
      icon: Icons.devices_rounded,
      color: Color(0xFF3B82F6),
      title: 'Cross Platform',
      description: 'Write once, deploy to iOS, Android, Web, Desktop, and Embedded systems.',
      link: 'See all platforms →',
    ),
    _FeatureItem(
      icon: Icons.palette_rounded,
      color: Color(0xFF8B5CF6),
      title: 'Pixel Perfect UI',
      description: 'Complete control over every pixel with a flexible, composable widget system.',
      link: 'View widgets →',
    ),
    _FeatureItem(
      icon: Icons.lock_outline_rounded,
      color: Color(0xFF10B981),
      title: 'Secure by Default',
      description: 'Built-in security primitives, certificate pinning, and encrypted storage.',
      link: 'Read security docs →',
    ),
    _FeatureItem(
      icon: Icons.analytics_outlined,
      color: Color(0xFFEC4899),
      title: 'Rich Analytics',
      description: 'Integrated telemetry, crash reporting, and A/B testing out of the box.',
      link: 'Set up analytics →',
    ),
    _FeatureItem(
      icon: Icons.extension_outlined,
      color: Color(0xFF6366F1),
      title: 'Plugin Ecosystem',
      description: 'Thousands of pub.dev packages ready to use with plug-and-play simplicity.',
      link: 'Browse packages →',
    ),
    _FeatureItem(
      icon: Icons.cloud_sync_outlined,
      color: Color(0xFF0EA5E9),
      title: 'Cloud Sync',
      description: 'Seamless Firebase and Supabase integration for real-time data and auth.',
      link: 'Connect cloud →',
    ),
    _FeatureItem(
      icon: Icons.notifications_none_rounded,
      color: Color(0xFFF97316),
      title: 'Push Notifications',
      description: 'Rich push notifications with deep linking, scheduling, and segmentation.',
      link: 'Configure push →',
    ),
    _FeatureItem(
      icon: Icons.support_agent_rounded,
      color: Color(0xFF14B8A6),
      title: '24/7 Support',
      description: 'Enterprise-grade support with SLAs, dedicated engineers, and training.',
      link: 'Contact support →',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : const Color(0xFFF9F9FB);
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(fg, muted),
            Expanded(child: _buildGrid()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Color fg, Color muted) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
      child: Column(
        children: [
          Text(
            'Everything you need',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: fg,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'A powerful platform built for modern app development.\nAll the tools you need, in one place.',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.6),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: GridView.builder(
        itemCount: _items.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 300,
          mainAxisExtent: 200,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, i) => _FeatureCard(item: _items[i]),
      ),
    );
  }
}

class _FeatureItem {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final String link;

  const _FeatureItem({
    required this.icon,
    required this.color,
    required this.title,
    required this.description,
    required this.link,
  });
}

class _FeatureCard extends StatefulWidget {
  final _FeatureItem item;
  const _FeatureCard({required this.item});

  @override
  State<_FeatureCard> createState() => _FeatureCardState();
}

class _FeatureCardState extends State<_FeatureCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;
    final item = widget.item;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _hovered
                  ? item.color.withValues(alpha: 0.4)
                  : border,
            ),
            boxShadow: [
              if (_hovered)
                BoxShadow(
                  color: item.color.withValues(alpha: 0.12),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(item.icon, size: 22, color: item.color),
              ),
              const SizedBox(height: 14),
              Text(
                item.title,
                style: GoogleFonts.inter(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: fg,
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  item.description,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: muted,
                    height: 1.5,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Flexible(
                    child: Text(
                      item.link,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: item.color,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 2),
                  AnimatedSlide(
                    duration: const Duration(milliseconds: 150),
                    offset: _hovered
                        ? const Offset(0.15, 0)
                        : Offset.zero,
                    child: Icon(
                        Icons.arrow_forward_rounded, size: 13, color: item.color),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
