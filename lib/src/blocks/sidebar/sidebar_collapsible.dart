import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Sidebar - 01: Collapsible Sections
///
/// A sidebar with search cmd dialog, collapsible navigation sections
/// (Favorites, Teams, Topics), user profile, and utility popups in footer.
///
/// Web source: blocks.so/sidebar-01
class SidebarCollapsible extends StatefulWidget {
  const SidebarCollapsible({super.key});

  @override
  State<SidebarCollapsible> createState() => _Sidebar01State();
}

class _SidebarData {
  static const user = {
    'name': 'ephraim',
    'email': 'ephraim@blocks.so',
    'avatar': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=80&fit=crop&q=80',
  };

  static const navMain = [
    {'id': 'overview', 'title': 'Overview', 'icon': Icons.dashboard_outlined},
    {'id': 'tasks', 'title': 'Tasks', 'icon': Icons.list_alt_rounded},
    {'id': 'meetings', 'title': 'Meetings', 'icon': Icons.calendar_month_outlined},
    {'id': 'notes', 'title': 'Notes', 'icon': Icons.book_outlined},
    {'id': 'calendar', 'title': 'Calendar', 'icon': Icons.calendar_today_rounded},
    {'id': 'completed', 'title': 'Completed', 'icon': Icons.task_alt_rounded},
    {'id': 'notifications', 'title': 'Notifications', 'icon': Icons.notifications_none_rounded},
  ];

  static const favorites = [
    {'id': 'design', 'title': 'Design', 'color': Color(0xFF4ADE80)},
    {'id': 'development', 'title': 'Development', 'color': Color(0xFF60A5FA)},
    {'id': 'workshop', 'title': 'Workshop', 'color': Color(0xFFFBBF24)},
    {'id': 'personal', 'title': 'Personal', 'color': Color(0xFFF87171)},
  ];

  static const teams = [
    {'id': 'engineering', 'title': 'Engineering', 'icon': Icons.settings_applications_outlined},
    {'id': 'marketing', 'title': 'Marketing', 'icon': Icons.campaign_outlined},
  ];

  static const topics = [
    {'id': 'product-updates', 'title': 'Product Updates', 'icon': Icons.inventory_2_outlined},
    {'id': 'company-news', 'title': 'Company News', 'icon': Icons.newspaper_rounded},
  ];
}

class _Sidebar01State extends State<SidebarCollapsible> {
  String _activeRoute = 'overview';
  bool _favExpanded = true;
  bool _teamsExpanded = false;
  bool _topicsExpanded = false;

  void _showSearchDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const _SearchDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final borderColor = isDark ? AppColors.borderDark : AppColors.borderLight;
    final fgColor = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final mutedColor = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final activeBg = isDark ? AppColors.mutedDark : AppColors.mutedLight;

    return Container(
      width: 256,
      decoration: BoxDecoration(
        color: bg,
        border: Border(right: BorderSide(color: borderColor)),
      ),
      child: Column(
        children: [
          // ── Header Search Button ────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: InkWell(
              onTap: () => _showSearchDialog(context),
              borderRadius: BorderRadius.circular(AppColors.radiusMd),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: borderColor),
                  borderRadius: BorderRadius.circular(AppColors.radiusMd),
                ),
                child: Row(
                  children: [
                    Icon(Icons.search_rounded, size: 16, color: mutedColor),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Search',
                        style: GoogleFonts.inter(fontSize: 13, color: mutedColor),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                      decoration: BoxDecoration(
                        border: Border.all(color: borderColor),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '⌘K',
                        style: GoogleFonts.inter(fontSize: 10, color: mutedColor, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Scrollable Sections ──────────────────────────
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              children: [
                // Nav Main Items
                ..._SidebarData.navMain.map((item) {
                  final isActive = _activeRoute == item['id'];
                  final icon = item['icon'] as IconData;
                  final title = item['title'] as String;

                  return _buildMenuButton(
                    icon: icon,
                    label: title,
                    isActive: isActive,
                    activeBg: activeBg,
                    fgColor: fgColor,
                    mutedColor: mutedColor,
                    onTap: () => setState(() => _activeRoute = item['id'] as String),
                  );
                }),

                const Divider(height: 16),

                // Collapsible Favorites
                _buildCollapsibleGroup(
                  title: 'Favorites',
                  isExpanded: _favExpanded,
                  mutedColor: mutedColor,
                  fgColor: fgColor,
                  onToggle: () => setState(() => _favExpanded = !_favExpanded),
                  children: _SidebarData.favorites.map((fav) {
                    final color = fav['color'] as Color;
                    final title = fav['title'] as String;
                    return _buildSubMenuButton(
                      leading: Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                      ),
                      label: title,
                      fgColor: fgColor,
                      onTap: () {},
                    );
                  }).toList(),
                ),

                const SizedBox(height: 8),

                // Collapsible Teams
                _buildCollapsibleGroup(
                  title: 'Teams',
                  isExpanded: _teamsExpanded,
                  mutedColor: mutedColor,
                  fgColor: fgColor,
                  onToggle: () => setState(() => _teamsExpanded = !_teamsExpanded),
                  children: _SidebarData.teams.map((team) {
                    final icon = team['icon'] as IconData;
                    final title = team['title'] as String;
                    return _buildSubMenuButton(
                      leading: Icon(icon, size: 14, color: mutedColor),
                      label: title,
                      fgColor: fgColor,
                      onTap: () {},
                    );
                  }).toList(),
                ),

                const SizedBox(height: 8),

                // Collapsible Topics
                _buildCollapsibleGroup(
                  title: 'Topics',
                  isExpanded: _topicsExpanded,
                  mutedColor: mutedColor,
                  fgColor: fgColor,
                  onToggle: () => setState(() => _topicsExpanded = !_topicsExpanded),
                  children: _SidebarData.topics.map((topic) {
                    final icon = topic['icon'] as IconData;
                    final title = topic['title'] as String;
                    return _buildSubMenuButton(
                      leading: Icon(icon, size: 14, color: mutedColor),
                      label: title,
                      fgColor: fgColor,
                      onTap: () {},
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          // ── Footer ───────────────────────────────────────
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: borderColor)),
            ),
            child: Row(
              children: [
                // Avatar dropdown selector
                PopupMenuButton<String>(
                  tooltip: 'User menu',
                  color: bg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: borderColor),
                  ),
                  onSelected: (val) {},
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'profile',
                      child: Row(
                        children: [
                          Icon(Icons.person_outline_rounded, size: 16, color: mutedColor),
                          const SizedBox(width: 8),
                          Text('Profile', style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'settings',
                      child: Row(
                        children: [
                          Icon(Icons.settings_outlined, size: 16, color: mutedColor),
                          const SizedBox(width: 8),
                          Text('Settings', style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem(
                      value: 'logout',
                      child: Row(
                        children: [
                          Icon(Icons.logout_rounded, size: 16, color: AppColors.destructiveLight),
                          const SizedBox(width: 8),
                          Text('Logout', style: GoogleFonts.inter(fontSize: 13, color: AppColors.destructiveLight)),
                        ],
                      ),
                    ),
                  ],
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundImage: NetworkImage(_SidebarData.user['avatar']!),
                        backgroundColor: Colors.transparent,
                      ),
                      const SizedBox(width: 8),
                      Icon(Icons.keyboard_arrow_up_rounded, size: 16, color: mutedColor),
                    ],
                  ),
                ),

                const SizedBox(width: 8),

                // Tooltip Info
                Tooltip(
                  message: 'User Information\nMore details about the current user can be displayed here.',
                  decoration: BoxDecoration(
                    color: bg,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: borderColor),
                  ),
                  textStyle: GoogleFonts.inter(fontSize: 11, color: fgColor),
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  preferBelow: false,
                  child: Icon(Icons.help_outline_rounded, size: 16, color: mutedColor),
                ),

                const Spacer(),

                // Plus action dropdown button
                PopupMenuButton<String>(
                  tooltip: 'Add new items',
                  icon: Icon(Icons.add_rounded, size: 18, color: fgColor),
                  color: bg,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: borderColor),
                  ),
                  onSelected: (val) {},
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      enabled: false,
                      child: Text(
                        'Add New',
                        style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: mutedColor),
                      ),
                    ),
                    PopupMenuItem(
                      value: 'item',
                      child: Row(
                        children: [
                          Icon(Icons.add_circle_outline_rounded, size: 16, color: mutedColor),
                          const SizedBox(width: 8),
                          Text('Add New Item', style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'bookmark',
                      child: Row(
                        children: [
                          Icon(Icons.bookmark_border_rounded, size: 16, color: mutedColor),
                          const SizedBox(width: 8),
                          Text('Add Bookmark', style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'integration',
                      child: Row(
                        children: [
                          Icon(Icons.extension_outlined, size: 16, color: mutedColor),
                          const SizedBox(width: 8),
                          Text('Add Integration', style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeBg,
    required Color fgColor,
    required Color mutedColor,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: isActive ? activeBg : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: isActive ? fgColor : mutedColor),
              const SizedBox(width: 10),
              Text(
                label,
                style: GoogleFonts.inter(
                  fontSize: 13,
                  fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                  color: fgColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollapsibleGroup({
    required String title,
    required bool isExpanded,
    required Color mutedColor,
    required Color fgColor,
    required VoidCallback onToggle,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: onToggle,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: mutedColor),
                ),
                Icon(
                  isExpanded ? Icons.keyboard_arrow_down_rounded : Icons.keyboard_arrow_right_rounded,
                  size: 14,
                  color: mutedColor,
                ),
              ],
            ),
          ),
        ),
        if (isExpanded)
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Column(
              children: children,
            ),
          ),
      ],
    );
  }

  Widget _buildSubMenuButton({
    required Widget leading,
    required String label,
    required Color fgColor,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          child: Row(
            children: [
              leading,
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  label,
                  style: GoogleFonts.inter(fontSize: 13, color: fgColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SearchDialog extends StatefulWidget {
  const _SearchDialog();

  @override
  State<_SearchDialog> createState() => _SearchDialogState();
}

class _SearchDialogState extends State<_SearchDialog> {
  final TextEditingController _filter = TextEditingController();
  List<Map<String, dynamic>> _filteredNav = _SidebarData.navMain;

  @override
  void initState() {
    super.initState();
    _filter.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _filter.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _filter.text.trim().toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredNav = _SidebarData.navMain;
      } else {
        _filteredNav = _SidebarData.navMain
            .where((item) => (item['title'] as String).toLowerCase().contains(query))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;

    return Dialog(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
        side: BorderSide(color: border),
      ),
      child: Container(
        width: 480,
        constraints: const BoxConstraints(maxHeight: 350),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search Input
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Icon(Icons.search_rounded, color: muted, size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _filter,
                      autofocus: true,
                      style: GoogleFonts.inter(fontSize: 14, color: fg),
                      decoration: InputDecoration(
                        hintText: 'Search everything...',
                        hintStyle: GoogleFonts.inter(color: muted, fontSize: 14),
                        border: InputBorder.none,
                        isDense: true,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),

            // Results List
            Expanded(
              child: _filteredNav.isEmpty
                  ? Center(
                      child: Text(
                        'No results found.',
                        style: GoogleFonts.inter(fontSize: 13, color: muted),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _filteredNav.length,
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      itemBuilder: (context, idx) {
                        final item = _filteredNav[idx];
                        return ListTile(
                          dense: true,
                          leading: Icon(item['icon'] as IconData, size: 16, color: muted),
                          title: Text(
                            item['title'] as String,
                            style: GoogleFonts.inter(fontSize: 13, color: fg),
                          ),
                          onTap: () => Navigator.pop(context),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
