import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Command Menu - 01: Command Menu with Groups
///
/// A spotlight-style command palette with categorized command groups,
/// live search filtering, and keyboard shortcut hints in the footer.
///
/// Web source: blocks.so/command-menu-01
class CommandMenuGroups extends StatefulWidget {
  const CommandMenuGroups({super.key});

  @override
  State<CommandMenuGroups> createState() => _CommandMenu01State();
}

class _CommandGroup {
  final String label;
  final List<_CommandItem> items;
  const _CommandGroup({required this.label, required this.items});
}

class _CommandItem {
  final String id;
  final String label;
  final IconData icon;
  final Color? iconColor;
  final String? shortcut;

  const _CommandItem({
    required this.id,
    required this.label,
    required this.icon,
    this.iconColor,
    this.shortcut,
  });
}

class _CommandMenu01State extends State<CommandMenuGroups> {
  final _controller = TextEditingController();
  String _query = '';
  int _selectedIndex = 0;

  static const _groups = [
    _CommandGroup(
      label: 'Suggestions',
      items: [
        _CommandItem(
          id: 'home',
          label: 'Go to Home',
          icon: Icons.home_outlined,
          shortcut: '⌘H',
        ),
        _CommandItem(
          id: 'profile',
          label: 'Go to Profile',
          icon: Icons.person_outline_rounded,
          shortcut: '⌘P',
        ),
        _CommandItem(
          id: 'settings',
          label: 'Settings',
          icon: Icons.settings_outlined,
          shortcut: '⌘,',
        ),
      ],
    ),
    _CommandGroup(
      label: 'Projects',
      items: [
        _CommandItem(
          id: 'proj1',
          label: 'Design System',
          icon: Icons.palette_outlined,
          iconColor: Color(0xFF8B5CF6),
        ),
        _CommandItem(
          id: 'proj2',
          label: 'Mobile App v2',
          icon: Icons.phone_iphone_outlined,
          iconColor: Color(0xFF3B82F6),
        ),
        _CommandItem(
          id: 'proj3',
          label: 'Analytics Dashboard',
          icon: Icons.bar_chart_rounded,
          iconColor: Color(0xFF10B981),
        ),
        _CommandItem(
          id: 'proj4',
          label: 'Marketing Site',
          icon: Icons.language_outlined,
          iconColor: Color(0xFFF59E0B),
        ),
      ],
    ),
    _CommandGroup(
      label: 'Actions',
      items: [
        _CommandItem(
          id: 'new',
          label: 'New Project',
          icon: Icons.add_circle_outline_rounded,
          shortcut: '⌘N',
        ),
        _CommandItem(
          id: 'invite',
          label: 'Invite Team Member',
          icon: Icons.person_add_alt_1_outlined,
        ),
        _CommandItem(
          id: 'export',
          label: 'Export Data',
          icon: Icons.download_outlined,
          shortcut: '⌘E',
        ),
        _CommandItem(
          id: 'theme',
          label: 'Toggle Theme',
          icon: Icons.dark_mode_outlined,
          shortcut: '⌘T',
        ),
      ],
    ),
  ];

  List<({String groupLabel, _CommandItem item})> get _flatFiltered {
    final results = <({String groupLabel, _CommandItem item})>[];
    for (final group in _groups) {
      for (final item in group.items) {
        if (_query.isEmpty ||
            item.label.toLowerCase().contains(_query.toLowerCase())) {
          results.add((groupLabel: group.label, item: item));
        }
      }
    }
    return results;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark
        ? AppColors.mutedForegroundDark
        : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark
        ? AppColors.secondaryDark
        : AppColors.secondaryLight;

    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.35),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  'Command Menu · Press ⌘K to open',
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Flexible(
                child: Container(
                  width: 560,
                  constraints: const BoxConstraints(maxHeight: 480),
                  decoration: BoxDecoration(
                    color: card,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 40,
                        offset: const Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildSearchBar(fg, muted, border),
                      Divider(height: 1, color: border),
                      Flexible(
                        child: _buildResults(fg, muted, border, bg, secondary),
                      ),
                      Divider(height: 1, color: border),
                      _buildFooter(muted),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar(Color fg, Color muted, Color border) {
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
                hintText: 'Search commands...',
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
                decoration: BoxDecoration(
                  color: border,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.close, size: 11, color: muted),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResults(
    Color fg,
    Color muted,
    Color border,
    Color bg,
    Color secondary,
  ) {
    if (_query.isEmpty) {
      return _buildGroupedResults(fg, muted, border, bg, secondary);
    }
    final flat = _flatFiltered;
    if (flat.isEmpty) return _buildEmpty(muted);
    return _buildFlatResults(flat, fg, muted, border, bg, secondary);
  }

  Widget _buildGroupedResults(
    Color fg,
    Color muted,
    Color border,
    Color bg,
    Color secondary,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      shrinkWrap: true,
      children: [
        for (final group in _groups) ...[
          _buildGroupLabel(group.label, muted),
          for (final item in group.items)
            _buildItem(item, fg, muted, border, bg, secondary),
          const SizedBox(height: 4),
        ],
      ],
    );
  }

  Widget _buildFlatResults(
    List<({String groupLabel, _CommandItem item})> flat,
    Color fg,
    Color muted,
    Color border,
    Color bg,
    Color secondary,
  ) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      shrinkWrap: true,
      itemCount: flat.length,
      itemBuilder: (context, i) => _buildItem(
        flat[i].item,
        fg,
        muted,
        border,
        bg,
        secondary,
        forcedIndex: i,
      ),
    );
  }

  Widget _buildEmpty(Color muted) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 32),
      child: Column(
        children: [
          Icon(Icons.search_off_rounded, size: 32, color: muted),
          const SizedBox(height: 12),
          Text(
            'No results for "$_query"',
            style: GoogleFonts.inter(fontSize: 14, color: muted),
          ),
        ],
      ),
    );
  }

  Widget _buildGroupLabel(String label, Color muted) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        label,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
          color: muted,
        ),
      ),
    );
  }

  Widget _buildItem(
    _CommandItem item,
    Color fg,
    Color muted,
    Color border,
    Color bg,
    Color secondary, {
    int? forcedIndex,
  }) {
    final allFlat = _flatFiltered;
    final idx = forcedIndex ?? allFlat.indexWhere((e) => e.item.id == item.id);
    final isSelected = idx == _selectedIndex;

    return MouseRegion(
      onEnter: (_) => setState(() => _selectedIndex = idx),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          decoration: BoxDecoration(
            color: isSelected ? secondary : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: bg,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(item.icon, size: 16, color: item.iconColor ?? fg),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item.label,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: fg,
                  ),
                ),
              ),
              if (item.shortcut != null)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: border),
                  ),
                  child: Text(
                    item.shortcut!,
                    style: GoogleFonts.inter(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: muted,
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
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _footerHint('↑↓', 'Navigate', muted),
          const SizedBox(width: 16),
          _footerHint('↵', 'Select', muted),
          const SizedBox(width: 16),
          _footerHint('esc', 'Close', muted),
        ],
      ),
    );
  }

  Widget _footerHint(String key, String label, Color color) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
          decoration: BoxDecoration(
            border: Border.all(color: color.withValues(alpha: 0.5)),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            key,
            style: GoogleFonts.inter(
              fontSize: 10,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(width: 5),
        Text(label, style: GoogleFonts.inter(fontSize: 11, color: color)),
      ],
    );
  }
}
