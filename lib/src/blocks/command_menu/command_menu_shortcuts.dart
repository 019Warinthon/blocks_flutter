import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Command Menu - 02: Command Menu with Keyboard Shortcuts
///
/// A command palette that prominently features keyboard shortcut key badges,
/// categorized by File / Edit / View / Collaboration action type.
///
/// Web source: blocks.so/command-menu-02
class CommandMenuShortcuts extends StatefulWidget {
  const CommandMenuShortcuts({super.key});

  @override
  State<CommandMenuShortcuts> createState() => _CommandMenu02State();
}

class _ShortcutItem {
  final String label;
  final IconData icon;
  final List<String> keys;
  final Color? accentColor;
  final String category;

  const _ShortcutItem({
    required this.label,
    required this.icon,
    required this.keys,
    this.accentColor,
    required this.category,
  });
}

class _CommandMenu02State extends State<CommandMenuShortcuts> {
  final _controller = TextEditingController();
  String _query = '';
  int _selectedIndex = 0;

  static const _allItems = [
    _ShortcutItem(label: 'New Document',    icon: Icons.add_outlined,            keys: ['⌘', 'N'], category: 'File',          accentColor: Color(0xFF3B82F6)),
    _ShortcutItem(label: 'Open File',       icon: Icons.folder_open_outlined,    keys: ['⌘', 'O'], category: 'File'),
    _ShortcutItem(label: 'Save',            icon: Icons.save_outlined,           keys: ['⌘', 'S'], category: 'File',          accentColor: Color(0xFF10B981)),
    _ShortcutItem(label: 'Save As...',      icon: Icons.save_as_outlined,        keys: ['⌘', '⇧', 'S'], category: 'File'),
    _ShortcutItem(label: 'Undo',            icon: Icons.undo_rounded,            keys: ['⌘', 'Z'], category: 'Edit'),
    _ShortcutItem(label: 'Redo',            icon: Icons.redo_rounded,            keys: ['⌘', '⇧', 'Z'], category: 'Edit'),
    _ShortcutItem(label: 'Cut',             icon: Icons.content_cut_rounded,     keys: ['⌘', 'X'], category: 'Edit'),
    _ShortcutItem(label: 'Copy',            icon: Icons.content_copy_rounded,    keys: ['⌘', 'C'], category: 'Edit'),
    _ShortcutItem(label: 'Paste',           icon: Icons.content_paste_rounded,   keys: ['⌘', 'V'], category: 'Edit'),
    _ShortcutItem(label: 'Find & Replace',  icon: Icons.find_replace_rounded,    keys: ['⌘', 'H'], category: 'View',          accentColor: Color(0xFF8B5CF6)),
    _ShortcutItem(label: 'Toggle Sidebar',  icon: Icons.view_sidebar_outlined,   keys: ['⌘', 'B'], category: 'View'),
    _ShortcutItem(label: 'Command Palette', icon: Icons.terminal_rounded,        keys: ['⌘', 'K'], category: 'View',          accentColor: Color(0xFFF59E0B)),
    _ShortcutItem(label: 'Zoom In',         icon: Icons.zoom_in_rounded,         keys: ['⌘', '+'], category: 'View'),
    _ShortcutItem(label: 'Zoom Out',        icon: Icons.zoom_out_rounded,        keys: ['⌘', '-'], category: 'View'),
    _ShortcutItem(label: 'Share',           icon: Icons.share_outlined,          keys: ['⌘', '⇧', 'I'], category: 'Collaboration', accentColor: Color(0xFFEC4899)),
    _ShortcutItem(label: 'Comments',        icon: Icons.comment_outlined,        keys: ['⌘', '⇧', 'C'], category: 'Collaboration'),
  ];

  List<_ShortcutItem> get _filtered => _query.isEmpty
      ? _allItems
      : _allItems
          .where((i) =>
              i.label.toLowerCase().contains(_query.toLowerCase()))
          .toList();

  Map<String, List<_ShortcutItem>> get _grouped {
    final map = <String, List<_ShortcutItem>>{};
    for (final item in _filtered) {
      map.putIfAbsent(item.category, () => []).add(item);
    }
    return map;
  }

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
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.3),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: 580,
            constraints: const BoxConstraints(maxHeight: 520),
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
                _buildSearch(fg, muted, border, secondary),
                Divider(height: 1, color: border),
                Flexible(
                    child: _buildBody(fg, muted, border, bg, secondary)),
                Divider(height: 1, color: border),
                _buildFooter(fg, muted, border),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearch(
      Color fg, Color muted, Color border, Color secondary) {
    return Row(
      children: [
        const SizedBox(width: 16),
        Icon(Icons.search_rounded, size: 20, color: muted),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            controller: _controller,
            autofocus: true,
            onChanged: (v) => setState(() => _query = v),
            style: GoogleFonts.inter(fontSize: 15, color: fg),
            decoration: InputDecoration(
              hintText: 'Search shortcuts...',
              hintStyle: GoogleFonts.inter(fontSize: 15, color: muted),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: secondary,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: border),
          ),
          child: Text(
            '⌘K',
            style: GoogleFonts.inter(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: muted,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody(
      Color fg, Color muted, Color border, Color bg, Color secondary) {
    final grouped = _grouped;
    if (grouped.isEmpty) return _buildEmpty(muted);
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      shrinkWrap: true,
      children: [
        for (final entry in grouped.entries) ...[
          _buildGroupLabel(entry.key, muted),
          for (final item in entry.value)
            _buildShortcutRow(item, fg, muted, border, bg, secondary),
          const SizedBox(height: 8),
        ],
      ],
    );
  }

  Widget _buildEmpty(Color muted) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          Icon(Icons.keyboard_outlined, size: 36, color: muted),
          const SizedBox(height: 12),
          Text('No shortcuts found',
              style: GoogleFonts.inter(fontSize: 14, color: muted)),
        ],
      ),
    );
  }

  Widget _buildGroupLabel(String label, Color muted) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Text(
        label.toUpperCase(),
        style: GoogleFonts.inter(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.0,
          color: muted,
        ),
      ),
    );
  }

  Widget _buildShortcutRow(
    _ShortcutItem item,
    Color fg, Color muted, Color border, Color bg, Color secondary,
  ) {
    final allFlat = _filtered;
    final idx = allFlat.indexOf(item);
    final isSelected = idx == _selectedIndex;

    return MouseRegion(
      onEnter: (_) => setState(() => _selectedIndex = idx),
      child: GestureDetector(
        onTap: () {},
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                  color: item.accentColor?.withValues(alpha: 0.12) ?? secondary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  item.icon,
                  size: 16,
                  color: item.accentColor ?? fg,
                ),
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
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (int i = 0; i < item.keys.length; i++) ...[
                    _buildKey(item.keys[i], fg, muted, border, bg),
                    if (i < item.keys.length - 1) const SizedBox(width: 3),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildKey(
      String key, Color fg, Color muted, Color border, Color bg) {
    return Container(
      constraints: const BoxConstraints(minWidth: 26),
      height: 22,
      padding: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            offset: const Offset(0, 1.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Center(
        child: Text(
          key,
          style: GoogleFonts.inter(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: fg,
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(Color fg, Color muted, Color border) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(Icons.keyboard_outlined, size: 14, color: muted),
          const SizedBox(width: 6),
          Text(
            '${_filtered.length} shortcuts',
            style: GoogleFonts.inter(fontSize: 12, color: muted),
          ),
          const Spacer(),
          _footerKey('↑↓', 'Navigate', muted, border),
          const SizedBox(width: 12),
          _footerKey('↵', 'Run', muted, border),
        ],
      ),
    );
  }

  Widget _footerKey(String key, String label, Color color, Color border) {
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
