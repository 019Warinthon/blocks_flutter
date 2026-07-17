import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/providers/theme_provider.dart';
import 'package:blocks_flutter/blocks_flutter.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  static const _categories = [
    _Category(path: '/dialogs',      title: 'Dialogs',       count: 12, icon: Icons.chat_bubble_outline,    color: Color(0xFF6366F1)),
    _Category(path: '/login',        title: 'Login & Signup', count: 9,  icon: Icons.lock_outline,            color: Color(0xFF8B5CF6)),
    _Category(path: '/stats',        title: 'Stats',          count: 15, icon: Icons.bar_chart_rounded,       color: Color(0xFF3B82F6)),
    _Category(path: '/onboarding',   title: 'Onboarding',    count: 7,  icon: Icons.rocket_launch_outlined,  color: Color(0xFF10B981)),
    _Category(path: '/forms',        title: 'Form Layout',   count: 5,  icon: Icons.list_alt_outlined,       color: Color(0xFFF59E0B)),
    _Category(path: '/file-upload',  title: 'File Upload',   count: 6,  icon: Icons.upload_file_outlined,    color: Color(0xFFEF4444)),
    _Category(path: '/tables',       title: 'Tables',         count: 5,  icon: Icons.table_chart_outlined,    color: Color(0xFF06B6D4)),
    _Category(path: '/ai',           title: 'AI Chat',        count: 5,  icon: Icons.auto_awesome_outlined,   color: Color(0xFFA855F7)),
    _Category(path: '/sidebar',      title: 'Sidebar',        count: 6,  icon: Icons.view_sidebar_outlined,   color: Color(0xFF14B8A6)),
    _Category(path: '/grid-list',    title: 'Grid List',      count: 3,  icon: Icons.grid_view_outlined,      color: Color(0xFFF97316)),
    _Category(path: '/command-menu', title: 'Command Menu',   count: 3,  icon: Icons.terminal_outlined,       color: Color(0xFF64748B)),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg     = isDark ? AppColors.backgroundDark  : AppColors.backgroundLight;
    final fg     = isDark ? AppColors.foregroundDark  : AppColors.foregroundLight;
    final muted  = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark      : AppColors.borderLight;
    final card   = isDark ? AppColors.cardDark        : AppColors.cardLight;
    final total  = _categories.fold(0, (s, c) => s + c.count);

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        title: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.grid_view_rounded, size: 16, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Text(
              'Blocks Flutter',
              style: GoogleFonts.inter(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => ref.read(themeModeProvider.notifier).toggle(),
            icon: Icon(
              isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
              color: muted,
              size: 20,
            ),
            tooltip: 'Toggle theme',
          ),
          const SizedBox(width: 4),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: border, height: 1),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // ── Hero Section ──────────────────────────────────────────
          SliverToBoxAdapter(
            child: _HeroSection(fg: fg, muted: muted, total: total, isDark: isDark),
          ),

          // ── Category Grid ─────────────────────────────────────────
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, i) {
                  final delay = i * 0.06;
                  final animation = CurvedAnimation(
                    parent: _controller,
                    curve: Interval(delay.clamp(0.0, 1.0), (delay + 0.4).clamp(0.0, 1.0),
                        curve: Curves.easeOutCubic),
                  );
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 0.2),
                        end: Offset.zero,
                      ).animate(animation),
                      child: _CategoryCard(
                        category: _categories[i],
                        card: card,
                        fg: fg,
                        muted: muted,
                        border: border,
                        isDark: isDark,
                        onTap: () => context.push(_categories[i].path),
                      ),
                    ),
                  );
                },
                childCount: _categories.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Hero Section ────────────────────────────────────────────────────────────

class _HeroSection extends StatelessWidget {
  final Color fg, muted;
  final int total;
  final bool isDark;

  const _HeroSection({
    required this.fg,
    required this.muted,
    required this.total,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: const Color(0xFF6366F1).withValues(alpha: 0.3),
              ),
            ),
            child: Text(
              '$total blocks · 11 categories',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF6366F1),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'UI Components',
            style: GoogleFonts.inter(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: fg,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Production-ready Flutter blocks.\nImport once, use everywhere.',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: muted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

// ── Category Card ────────────────────────────────────────────────────────────

class _CategoryCard extends StatefulWidget {
  final _Category category;
  final Color card, fg, muted, border;
  final bool isDark;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.category,
    required this.card,
    required this.fg,
    required this.muted,
    required this.border,
    required this.isDark,
    required this.onTap,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final accent = widget.category.color;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit:  (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: widget.card,
          borderRadius: BorderRadius.circular(AppColors.radiusLg),
          border: Border.all(
            color: _hovered ? accent.withValues(alpha: 0.5) : widget.border,
            width: _hovered ? 1.5 : 1,
          ),
          boxShadow: _hovered
              ? [BoxShadow(color: accent.withValues(alpha: 0.15), blurRadius: 12, offset: const Offset(0, 4))]
              : [],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(AppColors.radiusLg),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Icon with colored background
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(widget.category.icon, color: accent, size: 18),
                  ),

                  // Title + count
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.category.title,
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: widget.fg,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: accent,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '${widget.category.count} blocks',
                            style: GoogleFonts.inter(
                              fontSize: 11,
                              color: widget.muted,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Data class ───────────────────────────────────────────────────────────────

class _Category {
  final String path, title;
  final int count;
  final IconData icon;
  final Color color;

  const _Category({
    required this.path,
    required this.title,
    required this.count,
    required this.icon,
    required this.color,
  });
}
