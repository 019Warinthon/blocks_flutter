import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Sidebar - 06: Sidebar Replacement
///
/// A single sidebar container (240px) that replaces the entire menu content
/// with sub-items when a category is tapped, showing a header with a back button.
///
/// Web source: blocks.so/sidebar-06
class SidebarReplacement extends StatefulWidget {
  const SidebarReplacement({super.key});

  @override
  State<SidebarReplacement> createState() => _Sidebar06State();
}

class _CategoryItem {
  final String id;
  final String label;
  final IconData icon;
  final String? badge;
  final List<_SubItem>? subItems;

  const _CategoryItem({
    required this.id,
    required this.label,
    required this.icon,
    this.badge,
    this.subItems,
  });
}

class _SubItem {
  final String id;
  final String label;
  final IconData icon;

  const _SubItem({
    required this.id,
    required this.label,
    required this.icon,
  });
}

class _Sidebar06State extends State<SidebarReplacement> {
  _CategoryItem? _activeCategory;
  String? _selectedSubItem;

  static const _teams = [
    {'name': 'OpenAI', 'plan': 'Enterprise', 'logo': Icons.blur_on_rounded},
    {'name': 'Anthropic', 'plan': 'Pro', 'logo': Icons.emergency_rounded},
  ];

  late Map<String, dynamic> _selectedTeam;

  static const List<_CategoryItem> _categories = [
    _CategoryItem(
      id: 'overview',
      label: 'Overview',
      icon: Icons.home_outlined,
      subItems: [
        _SubItem(id: 'dashboard', label: 'Dashboard', icon: Icons.bar_chart_rounded),
        _SubItem(id: 'activity', label: 'Activity', icon: Icons.trending_up_rounded),
      ],
    ),
    _CategoryItem(
      id: 'repositories',
      label: 'Repositories',
      icon: Icons.folder_copy_outlined,
      badge: '12',
      subItems: [
        _SubItem(id: 'all-repos', label: 'All Repositories', icon: Icons.folder_open_rounded),
        _SubItem(id: 'starred', label: 'Starred', icon: Icons.star_border_rounded),
        _SubItem(id: 'archived', label: 'Archived', icon: Icons.archive_outlined),
      ],
    ),
    _CategoryItem(
      id: 'pull-requests',
      label: 'Pull Requests',
      icon: Icons.merge_type_rounded,
      badge: '3',
      subItems: [
        _SubItem(id: 'open-prs', label: 'Open PRs', icon: Icons.merge_type_rounded),
        _SubItem(id: 'merged', label: 'Merged PRs', icon: Icons.done_all_rounded),
      ],
    ),
    _CategoryItem(
      id: 'issues',
      label: 'Issues',
      icon: Icons.bug_report_outlined,
      badge: '7',
      subItems: [
        _SubItem(id: 'active', label: 'Active', icon: Icons.bug_report_outlined),
        _SubItem(id: 'backlog', label: 'Backlog', icon: Icons.hourglass_empty_rounded),
      ],
    ),
    _CategoryItem(
      id: 'settings',
      label: 'Settings',
      icon: Icons.settings_outlined,
      subItems: [
        _SubItem(id: 'profile', label: 'Profile', icon: Icons.person_outline_rounded),
        _SubItem(id: 'notifications', label: 'Notifications', icon: Icons.notifications_none_rounded),
        _SubItem(id: 'webhooks', label: 'Webhooks', icon: Icons.webhook_rounded),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedTeam = _teams.first;
  }

  void _onCategoryTap(_CategoryItem item) {
    if (item.subItems != null) {
      setState(() {
        _activeCategory = item;
        _selectedSubItem = null;
      });
    }
  }

  void _onBackToMain() {
    setState(() {
      _activeCategory = null;
      _selectedSubItem = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final fgColor = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final mutedColor = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final activeBg = isDark ? AppColors.mutedDark : AppColors.mutedLight;

    return Center(
      child: Container(
        width: 240,
        decoration: BoxDecoration(
          color: bg,
          border: Border(right: BorderSide(color: borderColor)),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.1, 0),
                end: Offset.zero,
              ).animate(animation),
              child: FadeTransition(
                opacity: animation,
                child: child,
              ),
            );
          },
          child: _activeCategory != null
              ? _buildSubmenuView(_activeCategory!, fgColor, mutedColor, borderColor, activeBg)
              : _buildMainView(fgColor, mutedColor, borderColor, activeBg),
        ),
      ),
    );
  }

  Widget _buildMainView(Color fgColor, Color mutedColor, Color borderColor, Color activeBg) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      key: const ValueKey('main_view'),
      children: [
        // Workspace switcher header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: fgColor,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  _selectedTeam['logo'] as IconData,
                  size: 16,
                  color: isDark
                      ? AppColors.backgroundDark
                      : AppColors.backgroundLight,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedTeam['name'] as String,
                      style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fgColor),
                    ),
                    Text(
                      _selectedTeam['plan'] as String,
                      style: GoogleFonts.inter(fontSize: 10, color: mutedColor),
                    ),
                  ],
                ),
              ),
              PopupMenuButton<Map<String, dynamic>>(
                icon: Icon(Icons.unfold_more_rounded, size: 16, color: mutedColor),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                onSelected: (team) {
                  setState(() {
                    _selectedTeam = team;
                  });
                },
                itemBuilder: (context) => _teams
                    .map(
                      (team) => PopupMenuItem(
                        value: team,
                        child: Text(team['name'] as String, style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
        const Divider(height: 1),

        // List categories menu
        Expanded(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            children: _categories.map((item) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: InkWell(
                  onTap: () => _onCategoryTap(item),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Row(
                      children: [
                        Icon(item.icon, size: 16, color: mutedColor),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            item.label,
                            style: GoogleFonts.inter(fontSize: 13, color: fgColor),
                          ),
                        ),
                        if (item.badge != null)
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.mutedDark : AppColors.mutedLight,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              item.badge!,
                              style: GoogleFonts.inter(fontSize: 9, color: fgColor),
                            ),
                          ),
                        const SizedBox(width: 4),
                        Icon(Icons.chevron_right_rounded, size: 14, color: mutedColor),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildSubmenuView(
    _CategoryItem activeCat,
    Color fgColor,
    Color mutedColor,
    Color borderColor,
    Color activeBg,
  ) {
    return Column(
      key: const ValueKey('submenu_view'),
      children: [
        // Header with Back button
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: borderColor)),
          ),
          child: Row(
            children: [
              IconButton(
                icon: Icon(Icons.arrow_back_rounded, size: 18, color: mutedColor),
                onPressed: _onBackToMain,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  activeCat.label,
                  style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fgColor),
                ),
              ),
            ],
          ),
        ),

        // Submenu Items
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            itemCount: activeCat.subItems!.length,
            itemBuilder: (context, idx) {
              final sub = activeCat.subItems![idx];
              final isSelected = _selectedSubItem == sub.id;

              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _selectedSubItem = sub.id;
                    });
                  },
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected ? activeBg : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Icon(sub.icon, size: 14, color: isSelected ? fgColor : mutedColor),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            sub.label,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: isSelected ? FontWeight.w500 : FontWeight.normal,
                              color: fgColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
