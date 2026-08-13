import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Grid List - 02: Grid List with Links
///
/// A grid of article/resource cards, each fully tappable with tag, author,
/// read-time, and an animated external-link icon on hover.
///
/// Web source: blocks.so/grid-list-02
class GridListLinks extends StatefulWidget {
  const GridListLinks({super.key});

  @override
  State<GridListLinks> createState() => _GridList02State();
}

class _GridItem {
  final String title;
  final String excerpt;
  final String tag;
  final Color tagColor;
  final String readTime;
  final String author;
  final IconData tagIcon;

  const _GridItem({
    required this.title,
    required this.excerpt,
    required this.tag,
    required this.tagColor,
    required this.readTime,
    required this.author,
    required this.tagIcon,
  });
}

class _GridList02State extends State<GridListLinks> {
  int _hoveredIndex = -1;

  static const _items = [
    _GridItem(
      title: 'Getting Started with Flutter',
      excerpt:
          'A complete walkthrough of setting up your first Flutter project from scratch, covering toolchain setup, hot reload, and basic widgets.',
      tag: 'Tutorial',
      tagColor: Color(0xFF3B82F6),
      readTime: '5 min read',
      author: 'Sarah Chen',
      tagIcon: Icons.school_outlined,
    ),
    _GridItem(
      title: 'State Management Patterns',
      excerpt:
          'Deep dive into Riverpod, Bloc, and Provider — when to use which and how to migrate between them without breaking production apps.',
      tag: 'Engineering',
      tagColor: Color(0xFF8B5CF6),
      readTime: '8 min read',
      author: 'Marcus Lee',
      tagIcon: Icons.code_rounded,
    ),
    _GridItem(
      title: 'Animations That Feel Native',
      excerpt:
          'How to craft fluid micro-interactions and page transitions that match iOS and Android design language without third-party packages.',
      tag: 'Design',
      tagColor: Color(0xFFEC4899),
      readTime: '6 min read',
      author: 'Priya Nair',
      tagIcon: Icons.auto_awesome_outlined,
    ),
    _GridItem(
      title: 'Performance Optimization Tips',
      excerpt:
          'Practical techniques to reduce jank, minimize rebuild scope, and profile your app using Flutter DevTools like a pro.',
      tag: 'Engineering',
      tagColor: Color(0xFF8B5CF6),
      readTime: '10 min read',
      author: 'James Park',
      tagIcon: Icons.code_rounded,
    ),
    _GridItem(
      title: 'Custom Painter Masterclass',
      excerpt:
          'Build beautiful charts, shapes, and effects using CustomPainter — from basic paths to gradient fills and hit testing.',
      tag: 'Design',
      tagColor: Color(0xFFEC4899),
      readTime: '12 min read',
      author: 'Priya Nair',
      tagIcon: Icons.auto_awesome_outlined,
    ),
    _GridItem(
      title: 'Testing Flutter Apps End-to-End',
      excerpt:
          'Unit, widget, and integration testing strategies with real examples using flutter_test and patrol for comprehensive coverage.',
      tag: 'Tutorial',
      tagColor: Color(0xFF3B82F6),
      readTime: '7 min read',
      author: 'Sarah Chen',
      tagIcon: Icons.school_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : const Color(0xFFF9F9FB);
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(fg, muted, secondary),
            Expanded(child: _buildGrid(fg, muted, border, card)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(Color fg, Color muted, Color secondary) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: secondary,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.menu_book_rounded, size: 12, color: muted),
                const SizedBox(width: 6),
                Text(
                  'Resources',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: muted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Learn Flutter',
            style: GoogleFonts.inter(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Curated articles, tutorials, and guides to help you build better apps.',
            style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(Color fg, Color muted, Color border, Color card) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: GridView.builder(
        itemCount: _items.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 340,
          mainAxisExtent: 240,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, i) =>
            _buildCard(_items[i], i, fg, muted, border, card),
      ),
    );
  }

  Widget _buildCard(
      _GridItem item, int index, Color fg, Color muted, Color border, Color card) {
    final isHovered = _hoveredIndex == index;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hoveredIndex = index),
      onExit: (_) => setState(() => _hoveredIndex = -1),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHovered
                  ? item.tagColor.withValues(alpha: 0.4)
                  : border,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(
                    alpha: isHovered ? 0.08 : 0.04),
                blurRadius: isHovered ? 16 : 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: item.tagColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(item.tagIcon, size: 11, color: item.tagColor),
                        const SizedBox(width: 4),
                        Text(
                          item.tag,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: item.tagColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  AnimatedOpacity(
                    duration: const Duration(milliseconds: 150),
                    opacity: isHovered ? 1.0 : 0.0,
                    child: Icon(Icons.arrow_outward_rounded, size: 16, color: muted),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                item.title,
                style: GoogleFonts.inter(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: fg,
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  item.excerpt,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: muted,
                    height: 1.55,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 14),
              Divider(height: 1, color: border),
              const SizedBox(height: 12),
              Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundColor: item.tagColor.withValues(alpha: 0.15),
                    child: Text(
                      item.author[0],
                      style: GoogleFonts.inter(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: item.tagColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      item.author,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: fg,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    item.readTime,
                    style: GoogleFonts.inter(fontSize: 12, color: muted),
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
