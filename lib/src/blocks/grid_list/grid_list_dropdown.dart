import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Grid List - 01: Grid List with Dropdown
///
/// A responsive grid of project cards, each with a context-menu dropdown
/// showing Edit, Duplicate, Archive, and Delete actions.
///
/// Web source: blocks.so/grid-list-01
class GridListDropdown extends StatefulWidget {
  const GridListDropdown({super.key});

  @override
  State<GridListDropdown> createState() => _GridList01State();
}

class _GridItem {
  final String id;
  final String title;
  final String description;
  final String status;
  final Color statusColor;
  final String updatedAt;
  final IconData icon;
  final Color iconColor;

  const _GridItem({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.statusColor,
    required this.updatedAt,
    required this.icon,
    required this.iconColor,
  });
}

class _GridList01State extends State<GridListDropdown> {
  String _activeDropdown = '';
  String _filter = 'All';

  static const _filters = ['All', 'Active', 'Draft', 'Archived'];

  static const _items = [
    _GridItem(
      id: '1',
      title: 'Design System',
      description: 'A comprehensive UI component library for building consistent products.',
      status: 'Active',
      statusColor: Color(0xFF22C55E),
      updatedAt: '2h ago',
      icon: Icons.palette_outlined,
      iconColor: Color(0xFF8B5CF6),
    ),
    _GridItem(
      id: '2',
      title: 'Mobile App v2',
      description: 'Next generation mobile application with improved performance.',
      status: 'Active',
      statusColor: Color(0xFF22C55E),
      updatedAt: '4h ago',
      icon: Icons.phone_iphone_outlined,
      iconColor: Color(0xFF3B82F6),
    ),
    _GridItem(
      id: '3',
      title: 'Marketing Site',
      description: 'Revamped landing page with new brand identity and copy.',
      status: 'Draft',
      statusColor: Color(0xFFF59E0B),
      updatedAt: '1d ago',
      icon: Icons.language_outlined,
      iconColor: Color(0xFFF59E0B),
    ),
    _GridItem(
      id: '4',
      title: 'Analytics Dashboard',
      description: 'Real-time data visualization for key business metrics.',
      status: 'Active',
      statusColor: Color(0xFF22C55E),
      updatedAt: '3d ago',
      icon: Icons.bar_chart_rounded,
      iconColor: Color(0xFF10B981),
    ),
    _GridItem(
      id: '5',
      title: 'API Integration',
      description: 'Third-party API connections and webhook management system.',
      status: 'Draft',
      statusColor: Color(0xFFF59E0B),
      updatedAt: '5d ago',
      icon: Icons.api_outlined,
      iconColor: Color(0xFFEC4899),
    ),
    _GridItem(
      id: '6',
      title: 'User Research',
      description: 'Qualitative and quantitative research for product decisions.',
      status: 'Archived',
      statusColor: Color(0xFF6B7280),
      updatedAt: '1w ago',
      icon: Icons.people_outline_rounded,
      iconColor: Color(0xFF6B7280),
    ),
  ];

  List<_GridItem> get _filtered {
    if (_filter == 'All') return _items;
    return _items.where((item) => item.status == _filter).toList();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : const Color(0xFFF9F9FB);
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final card = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return GestureDetector(
      onTap: () => setState(() => _activeDropdown = ''),
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(fg, muted),
              _buildFilterBar(fg, muted, border, secondary),
              Expanded(child: _buildGrid(fg, muted, border, card)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Color fg, Color muted) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Projects',
                  style: GoogleFonts.inter(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: fg,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_filtered.length} projects',
                  style: GoogleFonts.inter(fontSize: 14, color: muted),
                ),
              ],
            ),
          ),
          _buildNewButton(fg),
        ],
      ),
    );
  }

  Widget _buildNewButton(Color fg) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: fg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextButton.icon(
        onPressed: () {},
        icon: const Icon(Icons.add, size: 16, color: Colors.white),
        label: Text(
          'New Project',
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget _buildFilterBar(Color fg, Color muted, Color border, Color secondary) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: _filters
              .map((f) => _buildFilterChip(f, fg, muted, border, secondary))
              .toList(),
        ),
      ),
    );
  }

  Widget _buildFilterChip(
      String filter, Color fg, Color muted, Color border, Color secondary) {
    final isActive = _filter == filter;
    return GestureDetector(
      onTap: () => setState(() => _filter = filter),
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? fg : secondary,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isActive ? Colors.transparent : border,
          ),
        ),
        child: Text(
          filter,
          style: GoogleFonts.inter(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.white : muted,
          ),
        ),
      ),
    );
  }

  Widget _buildGrid(Color fg, Color muted, Color border, Color card) {
    final items = _filtered;
    return Padding(
      padding: const EdgeInsets.all(24),
      child: GridView.builder(
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 340,
          mainAxisExtent: 210,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemBuilder: (context, i) => _buildCard(items[i], fg, muted, border, card),
      ),
    );
  }

  Widget _buildCard(
      _GridItem item, Color fg, Color muted, Color border, Color card) {
    final isOpen = _activeDropdown == item.id;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: border),
            boxShadow: [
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
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: item.iconColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(item.icon, size: 20, color: item.iconColor),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => setState(() {
                      _activeDropdown = isOpen ? '' : item.id;
                    }),
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: isOpen
                            ? border.withValues(alpha: 0.5)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(Icons.more_horiz, size: 18, color: muted),
                    ),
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
                ),
              ),
              const SizedBox(height: 6),
              Expanded(
                child: Text(
                  item.description,
                  style: GoogleFonts.inter(
                    fontSize: 13,
                    color: muted,
                    height: 1.5,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(
                      color: item.statusColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    item.status,
                    style: GoogleFonts.inter(fontSize: 12, color: muted),
                  ),
                  const Spacer(),
                  Icon(Icons.schedule_rounded, size: 12, color: muted),
                  const SizedBox(width: 4),
                  Text(
                    item.updatedAt,
                    style: GoogleFonts.inter(fontSize: 12, color: muted),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (isOpen)
          Positioned(
            top: 52,
            right: 0,
            child: _buildDropdown(fg, muted, border),
          ),
      ],
    );
  }

  Widget _buildDropdown(Color fg, Color muted, Color border) {
    return Material(
      elevation: 8,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(10),
      child: Builder(builder: (ctx) {
        final dark = Theme.of(ctx).brightness == Brightness.dark;
        final card = dark ? AppColors.cardDark : AppColors.cardLight;
        return Container(
          width: 160,
          padding: const EdgeInsets.symmetric(vertical: 4),
          decoration: BoxDecoration(
            color: card,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: border),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildMenuRow(Icons.edit_outlined, 'Edit', false, fg),
              _buildMenuRow(Icons.content_copy_outlined, 'Duplicate', false, fg),
              _buildMenuRow(Icons.archive_outlined, 'Archive', false, fg),
              Divider(height: 8, thickness: 1, color: border),
              _buildMenuRow(
                  Icons.delete_outline_rounded, 'Delete', true, fg),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildMenuRow(
      IconData icon, String label, bool isDanger, Color fg) {
    final color = isDanger ? const Color(0xFFEF4444) : fg;
    return InkWell(
      onTap: () => setState(() => _activeDropdown = ''),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        child: Row(
          children: [
            Icon(icon, size: 15, color: color),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
