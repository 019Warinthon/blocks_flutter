import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Command Menu - 03: Command Menu with Docs Search
///
/// A docs-search command palette with tab filters (All / Components / Guides /
/// API), breadcrumb paths, content preview snippets, and type badges.
///
/// Web source: blocks.so/command-menu-03
class CommandMenuDocsSearch extends StatefulWidget {
  const CommandMenuDocsSearch({super.key});

  @override
  State<CommandMenuDocsSearch> createState() => _CommandMenu03State();
}

class _DocResult {
  final String title;
  final List<String> breadcrumb;
  final String preview;
  final IconData icon;
  final Color color;
  final String type; // 'component' | 'guide' | 'api'

  const _DocResult({
    required this.title,
    required this.breadcrumb,
    required this.preview,
    required this.icon,
    required this.color,
    required this.type,
  });
}

class _CommandMenu03State extends State<CommandMenuDocsSearch> {
  final _controller = TextEditingController();
  String _query = '';
  int _selectedIndex = 0;
  String _activeTab = 'All';

  static const _tabs = ['All', 'Components', 'Guides', 'API'];

  static const _allResults = [
    _DocResult(
      title: 'Button Component',
      breadcrumb: ['Docs', 'Components', 'Button'],
      preview: 'A versatile button component supporting multiple variants: primary, secondary, ghost, destructive, and outline styles.',
      icon: Icons.smart_button_outlined,
      color: Color(0xFF3B82F6),
      type: 'component',
    ),
    _DocResult(
      title: 'Getting Started',
      breadcrumb: ['Docs', 'Getting Started'],
      preview: 'Install blocks_flutter via pub.dev and add it to your pubspec.yaml. Import the main library and start building.',
      icon: Icons.rocket_launch_outlined,
      color: Color(0xFF10B981),
      type: 'guide',
    ),
    _DocResult(
      title: 'AppColors',
      breadcrumb: ['API', 'Theme', 'AppColors'],
      preview: 'Color token definitions for the design system. Includes background, foreground, primary, secondary, muted, border, and destructive colors.',
      icon: Icons.palette_outlined,
      color: Color(0xFF8B5CF6),
      type: 'api',
    ),
    _DocResult(
      title: 'Input Component',
      breadcrumb: ['Docs', 'Components', 'Input'],
      preview: 'Text input with label, hint text, error state, prefix/suffix icons, and validation support out of the box.',
      icon: Icons.text_fields_rounded,
      color: Color(0xFF3B82F6),
      type: 'component',
    ),
    _DocResult(
      title: 'Dark Mode',
      breadcrumb: ['Docs', 'Guides', 'Theming'],
      preview: 'Learn how to enable dark mode, toggle themes at runtime, and override individual color tokens for custom brand colors.',
      icon: Icons.dark_mode_outlined,
      color: Color(0xFF10B981),
      type: 'guide',
    ),
    _DocResult(
      title: 'AppTheme.light()',
      breadcrumb: ['API', 'Theme', 'AppTheme'],
      preview: 'Returns a ThemeData configured for light mode with Inter font, consistent spacing, and all component themes pre-applied.',
      icon: Icons.code_rounded,
      color: Color(0xFFF59E0B),
      type: 'api',
    ),
    _DocResult(
      title: 'Dialog Component',
      breadcrumb: ['Docs', 'Components', 'Dialog'],
      preview: '12 pre-built dialog variants from simple confirmation to multi-step wizards with file upload and notification preferences.',
      icon: Icons.chat_bubble_outline_rounded,
      color: Color(0xFF3B82F6),
      type: 'component',
    ),
    _DocResult(
      title: 'Migration Guide v2',
      breadcrumb: ['Docs', 'Guides', 'Migration'],
      preview: 'Step-by-step instructions for migrating from v1 to v2, including breaking changes to BlocksButton and AppColors tokens.',
      icon: Icons.upgrade_rounded,
      color: Color(0xFFEC4899),
      type: 'guide',
    ),
  ];

  List<_DocResult> get _filtered => _allResults.where((r) {
        final matchTab = _activeTab == 'All' ||
            (_activeTab == 'Components' && r.type == 'component') ||
            (_activeTab == 'Guides'     && r.type == 'guide') ||
            (_activeTab == 'API'        && r.type == 'api');
        final matchQuery = _query.isEmpty ||
            r.title.toLowerCase().contains(_query.toLowerCase()) ||
            r.preview.toLowerCase().contains(_query.toLowerCase());
        return matchTab && matchQuery;
      }).toList();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.25),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 620,
            constraints: const BoxConstraints(maxHeight: 560),
            decoration: BoxDecoration(
              color: card,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: border),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.3),
                  blurRadius: 50,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildSearch(fg, muted, border),
                Divider(height: 1, color: border),
                _buildTabs(fg, muted, border, secondary),
                Divider(height: 1, color: border),
                Flexible(child: _buildResults(fg, muted, border, secondary)),
                Divider(height: 1, color: border),
                _buildFooter(muted),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearch(Color fg, Color muted, Color border) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(Icons.search_rounded, size: 20, color: muted),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (v) => setState(() {
                _query = v;
                _selectedIndex = 0;
              }),
              style: GoogleFonts.inter(fontSize: 15, color: fg),
              decoration: InputDecoration(
                hintText: 'Search documentation...',
                hintStyle: GoogleFonts.inter(fontSize: 15, color: muted),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (_query.isNotEmpty)
            GestureDetector(
              onTap: () => setState(() {
                _controller.clear();
                _query = '';
              }),
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(color: border, shape: BoxShape.circle),
                child: Icon(Icons.close, size: 11, color: muted),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTabs(
      Color fg, Color muted, Color border, Color secondary) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: _tabs.map((tab) {
          final isActive = _activeTab == tab;
          return GestureDetector(
            onTap: () => setState(() {
              _activeTab = tab;
              _selectedIndex = 0;
            }),
            child: Container(
              margin: const EdgeInsets.only(right: 4),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              decoration: BoxDecoration(
                color: isActive ? secondary : Colors.transparent,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(
                  color: isActive ? border : Colors.transparent,
                ),
              ),
              child: Text(
                tab,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                  color: isActive ? fg : muted,
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildResults(
      Color fg, Color muted, Color border, Color secondary) {
    final results = _filtered;
    if (results.isEmpty) return _buildEmpty(muted);
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      shrinkWrap: true,
      itemCount: results.length,
      itemBuilder: (context, i) =>
          _buildResultCard(results[i], i, fg, muted, border, secondary),
    );
  }

  Widget _buildEmpty(Color muted) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.menu_book_outlined, size: 36, color: muted),
          const SizedBox(height: 12),
          Text(
            _query.isEmpty
                ? 'No results in this category'
                : 'No docs found for "$_query"',
            style: GoogleFonts.inter(fontSize: 14, color: muted),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(
    _DocResult result,
    int index,
    Color fg, Color muted, Color border, Color secondary,
  ) {
    final isSelected = index == _selectedIndex;
    return MouseRegion(
      onEnter: (_) => setState(() => _selectedIndex = index),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isSelected ? secondary : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: result.color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Icon(result.icon, size: 18, color: result.color),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Breadcrumb
                    Row(
                      children: [
                        for (int i = 0; i < result.breadcrumb.length; i++) ...[
                          Text(
                            result.breadcrumb[i],
                            style: GoogleFonts.inter(fontSize: 11, color: muted),
                          ),
                          if (i < result.breadcrumb.length - 1)
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 4),
                              child: Icon(Icons.chevron_right_rounded,
                                  size: 12, color: muted),
                            ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      result.title,
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: fg,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      result.preview,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: muted,
                        height: 1.5,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: result.color.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Text(
                  result.type == 'api'
                      ? 'API'
                      : result.type == 'guide'
                          ? 'Guide'
                          : 'Component',
                  style: GoogleFonts.inter(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: result.color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(Color muted) {
    final count = _filtered.length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(Icons.menu_book_rounded, size: 14, color: muted),
          const SizedBox(width: 6),
          Text(
            '$count result${count == 1 ? '' : 's'}',
            style: GoogleFonts.inter(fontSize: 12, color: muted),
          ),
          const Spacer(),
          _footerHint('↑↓', 'Navigate', muted),
          const SizedBox(width: 12),
          _footerHint('↵', 'Open', muted),
          const SizedBox(width: 12),
          _footerHint('esc', 'Close', muted),
        ],
      ),
    );
  }

  Widget _footerHint(String key, String label, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: color.withValues(alpha: 0.4)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(key, style: GoogleFonts.inter(fontSize: 10, color: color)),
        ),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.inter(fontSize: 11, color: color)),
      ],
    );
  }
}
