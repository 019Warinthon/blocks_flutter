import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Sidebar - 05: Double-Sided
///
/// A primary narrow vertical panel (64px) for category switching
/// and a secondary companion panel (180px) for nested submenu items.
///
/// Web source: blocks.so/sidebar-05
class SidebarDouble extends StatefulWidget {
  const SidebarDouble({super.key});

  @override
  State<SidebarDouble> createState() => _Sidebar05State();
}

class _LeftNavItem {
  final String id;
  final String label;
  final IconData icon;
  final String? badge;
  final List<_SubNavItem>? subItems;

  const _LeftNavItem({
    required this.id,
    required this.label,
    required this.icon,
    this.badge,
    this.subItems,
  });
}

class _SubNavItem {
  final String id;
  final String label;
  final IconData icon;
  final String description;

  const _SubNavItem({
    required this.id,
    required this.label,
    required this.icon,
    required this.description,
  });
}

class _Sidebar05State extends State<SidebarDouble> {
  String _activeCategory = 'overview';
  String? _selectedSubItem;

  static const _teams = [
    {'name': 'OpenAI', 'plan': 'Enterprise', 'logo': Icons.blur_on_rounded},
    {'name': 'Anthropic', 'plan': 'Pro', 'logo': Icons.emergency_rounded},
    {'name': 'Google', 'plan': 'Free', 'logo': Icons.gps_fixed_rounded},
    {'name': 'Meta', 'plan': 'Free', 'logo': Icons.all_inclusive_rounded},
  ];

  late Map<String, dynamic> _selectedTeam;

  static const List<_LeftNavItem> _navItems = [
    _LeftNavItem(
      id: 'overview',
      label: 'Overview',
      icon: Icons.home_outlined,
      subItems: [
        _SubNavItem(
          id: 'dashboard',
          label: 'Dashboard',
          icon: Icons.bar_chart_rounded,
          description: 'Project overview and activity',
        ),
        _SubNavItem(
          id: 'activity',
          label: 'Activity',
          icon: Icons.trending_up_rounded,
          description: 'Recent commits and changes',
        ),
        _SubNavItem(
          id: 'insights',
          label: 'Insights',
          icon: Icons.gps_fixed_rounded,
          description: 'Code analytics and metrics',
        ),
      ],
    ),
    _LeftNavItem(
      id: 'repositories',
      label: 'Repositories',
      icon: Icons.folder_copy_outlined,
      badge: '12',
      subItems: [
        _SubNavItem(
          id: 'all-repos',
          label: 'All Repositories',
          icon: Icons.folder_open_rounded,
          description: 'Browse all repositories',
        ),
        _SubNavItem(
          id: 'starred',
          label: 'Starred',
          icon: Icons.star_border_rounded,
          description: 'Your starred repositories',
        ),
        _SubNavItem(
          id: 'archived',
          label: 'Archived',
          icon: Icons.archive_outlined,
          description: 'Archived repositories',
        ),
      ],
    ),
    _LeftNavItem(
      id: 'pull-requests',
      label: 'Pull Requests',
      icon: Icons.merge_type_rounded,
      badge: '3',
      subItems: [
        _SubNavItem(
          id: 'open-prs',
          label: 'Open PRs',
          icon: Icons.merge_type_rounded,
          description: 'Open pull requests',
        ),
        _SubNavItem(
          id: 'review-requests',
          label: 'Review Requests',
          icon: Icons.rate_review_outlined,
          description: 'PRs awaiting review',
        ),
        _SubNavItem(
          id: 'merged',
          label: 'Merged',
          icon: Icons.done_all_rounded,
          description: 'Merged pull requests',
        ),
      ],
    ),
    _LeftNavItem(
      id: 'issues',
      label: 'Issues',
      icon: Icons.bug_report_outlined,
      badge: '7',
      subItems: [
        _SubNavItem(
          id: 'active',
          label: 'Active Issues',
          icon: Icons.bug_report_outlined,
          description: 'Currently active issues',
        ),
        _SubNavItem(
          id: 'backlog',
          label: 'Backlog',
          icon: Icons.hourglass_empty_rounded,
          description: 'Future issues list',
        ),
      ],
    ),
    _LeftNavItem(
      id: 'settings',
      label: 'Settings',
      icon: Icons.settings_outlined,
      subItems: [
        _SubNavItem(
          id: 'profile',
          label: 'Profile',
          icon: Icons.person_outline_rounded,
          description: 'Your profile settings',
        ),
        _SubNavItem(
          id: 'notifications',
          label: 'Notifications',
          icon: Icons.notifications_none_rounded,
          description: 'Notification preferences',
        ),
        _SubNavItem(
          id: 'webhooks',
          label: 'Webhooks',
          icon: Icons.webhook_rounded,
          description: 'Webhook configurations',
        ),
      ],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _selectedTeam = _teams.first;
    _selectedSubItem = _navItems.first.subItems?.first.id;
  }

  void _selectCategory(String catId) {
    setState(() {
      _activeCategory = catId;
      final item = _navItems.firstWhere((element) => element.id == catId);
      _selectedSubItem = item.subItems?.first.id;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final fgColor = isDark
        ? AppColors.foregroundDark
        : AppColors.foregroundLight;
    final mutedColor = isDark
        ? AppColors.mutedForegroundDark
        : AppColors.mutedForegroundLight;
    final activeBg = isDark ? AppColors.mutedDark : AppColors.mutedLight;

    final activeItem = _navItems.firstWhere(
      (element) => element.id == _activeCategory,
    );

    return Row(
      children: [
        // ── Narrow Left Strip (64px) ────────────────────────
        Container(
          width: 64,
          decoration: BoxDecoration(
            color: bg,
            border: Border(right: BorderSide(color: borderColor)),
          ),
          child: Column(
            children: [
              // Team Swicher Icon Header
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: PopupMenuButton<Map<String, dynamic>>(
                  tooltip: 'Switch Team',
                  color: bg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: borderColor),
                  ),
                  onSelected: (team) {
                    setState(() {
                      _selectedTeam = team;
                    });
                  },
                  itemBuilder: (context) => _teams
                      .map(
                        (team) => PopupMenuItem(
                          value: team,
                          child: Row(
                            children: [
                              Icon(
                                team['logo'] as IconData,
                                size: 16,
                                color: mutedColor,
                              ),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    team['name'] as String,
                                    style: GoogleFonts.inter(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: fgColor,
                                    ),
                                  ),
                                  Text(
                                    team['plan'] as String,
                                    style: GoogleFonts.inter(
                                      fontSize: 10,
                                      color: mutedColor,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      )
                      .toList(),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.mutedDark
                          : AppColors.mutedLight,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: borderColor),
                    ),
                    child: Icon(
                      _selectedTeam['logo'] as IconData,
                      size: 20,
                      color: fgColor,
                    ),
                  ),
                ),
              ),

              // Categories Body
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  children: _navItems.map((item) {
                    final isActive = _activeCategory == item.id;
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Tooltip(
                          message: item.label,
                          preferBelow: false,
                          child: InkWell(
                            onTap: () => _selectCategory(item.id),
                            borderRadius: BorderRadius.circular(8),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? activeBg
                                        : Colors.transparent,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Icon(
                                    item.icon,
                                    size: 20,
                                    color: isActive ? fgColor : mutedColor,
                                  ),
                                ),
                                if (item.badge != null)
                                  Positioned(
                                    top: 2,
                                    right: 2,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                        vertical: 1,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.destructiveLight,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        item.badge!,
                                        style: GoogleFonts.inter(
                                          fontSize: 8,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              // Footer User profile dropdown
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: CircleAvatar(
                  radius: 14,
                  backgroundImage: const NetworkImage(
                    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=80&fit=crop&q=80',
                  ),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ],
          ),
        ),

        // ── Wider Right Strip (180px nested submenu items) ──
        Container(
          width: 180,
          decoration: BoxDecoration(
            color: bg,
            border: Border(right: BorderSide(color: borderColor)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header title matching left item label
              Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  activeItem.label,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: fgColor,
                  ),
                ),
              ),
              const Divider(height: 1),

              // Submenus List
              Expanded(
                child: activeItem.subItems == null
                    ? Center(
                        child: Text(
                          'No submenus',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: mutedColor,
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 8,
                        ),
                        itemCount: activeItem.subItems!.length,
                        itemBuilder: (context, idx) {
                          final sub = activeItem.subItems![idx];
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
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? activeBg
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      sub.icon,
                                      size: 14,
                                      color: isSelected ? fgColor : mutedColor,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            sub.label,
                                            style: GoogleFonts.inter(
                                              fontSize: 12,
                                              fontWeight: isSelected
                                                  ? FontWeight.w500
                                                  : FontWeight.normal,
                                              color: fgColor,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            sub.description,
                                            style: GoogleFonts.inter(
                                              fontSize: 9,
                                              color: mutedColor,
                                            ),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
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
          ),
        ),
      ],
    );
  }
}
