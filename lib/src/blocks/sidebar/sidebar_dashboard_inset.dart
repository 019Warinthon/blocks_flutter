import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Sidebar - 02: Dashboard Inset
///
/// A collapsible panel that shifts width between full and icon-only states,
/// supporting nested submenu route navigation lists, workspaces selector,
/// and header utility bell buttons.
///
/// Web source: blocks.so/sidebar-02
class SidebarDashboardInset extends StatefulWidget {
  const SidebarDashboardInset({super.key, this.isFloating = false});

  final bool isFloating;

  @override
  State<SidebarDashboardInset> createState() => _Sidebar02State();
}

class _RouteItem {
  final String id;
  final String title;
  final IconData icon;
  final List<_SubRoute>? subs;

  const _RouteItem({
    required this.id,
    required this.title,
    required this.icon,
    this.subs,
  });
}

class _SubRoute {
  final String title;
  final IconData? icon;

  const _SubRoute({required this.title, this.icon});
}

class _Sidebar02State extends State<SidebarDashboardInset> with SingleTickerProviderStateMixin {
  bool _isCollapsed = false;
  String _activeRoute = 'home';
  final Map<String, bool> _expandedSubmenus = {};

  static const _routes = [
    _RouteItem(id: 'home', title: 'Home', icon: Icons.home_outlined),
    _RouteItem(
      id: 'products',
      title: 'Products',
      icon: Icons.inventory_2_outlined,
      subs: [
        _SubRoute(title: 'Catalogue', icon: Icons.inventory_2_outlined),
        _SubRoute(title: 'Checkout Links', icon: Icons.link_rounded),
        _SubRoute(title: 'Discounts', icon: Icons.percent_rounded),
      ],
    ),
    _RouteItem(
      id: 'usage-billing',
      title: 'Usage Billing',
      icon: Icons.pie_chart_outline_rounded,
      subs: [
        _SubRoute(title: 'Meters', icon: Icons.pie_chart_outline_rounded),
        _SubRoute(title: 'Events', icon: Icons.query_builder_rounded),
      ],
    ),
    _RouteItem(id: 'benefits', title: 'Benefits', icon: Icons.star_border_rounded),
    _RouteItem(id: 'customers', title: 'Customers', icon: Icons.people_outline_rounded),
    _RouteItem(
      id: 'sales',
      title: 'Sales',
      icon: Icons.shopping_bag_outlined,
      subs: [
        _SubRoute(title: 'Orders', icon: Icons.shopping_bag_outlined),
        _SubRoute(title: 'Subscriptions', icon: Icons.repeat_rounded),
      ],
    ),
    _RouteItem(id: 'storefront', title: 'Storefront', icon: Icons.storefront_outlined),
    _RouteItem(id: 'analytics', title: 'Analytics', icon: Icons.trending_up_rounded),
    _RouteItem(
      id: 'finance',
      title: 'Finance',
      icon: Icons.attach_money_rounded,
      subs: [
        _SubRoute(title: 'Incoming'),
        _SubRoute(title: 'Outgoing'),
        _SubRoute(title: 'Payout Account'),
      ],
    ),
    _RouteItem(
      id: 'settings',
      title: 'Settings',
      icon: Icons.settings_outlined,
      subs: [
        _SubRoute(title: 'General'),
        _SubRoute(title: 'Webhooks'),
        _SubRoute(title: 'Custom Fields'),
      ],
    ),
  ];

  static const _teams = [
    {'name': 'Alpha Inc.', 'plan': 'Free'},
    {'name': 'Beta Corp.', 'plan': 'Business'},
    {'name': 'Gamma Tech', 'plan': 'Pro'},
  ];

  late Map<String, dynamic> _selectedTeam;

  @override
  void initState() {
    super.initState();
    _selectedTeam = _teams.first;
  }

  void _toggleCollapse() {
    setState(() {
      _isCollapsed = !_isCollapsed;
    });
  }

  void _toggleSubmenu(String id) {
    if (_isCollapsed) {
      setState(() {
        _isCollapsed = false;
        _expandedSubmenus[id] = true;
      });
      return;
    }
    setState(() {
      _expandedSubmenus[id] = !(_expandedSubmenus[id] ?? false);
    });
  }

  void _showNotificationsMenu(BuildContext context, Offset offset) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;

    showMenu(
      context: context,
      position: RelativeRect.fromLTRB(offset.dx, offset.dy + 24, offset.dx + 200, offset.dy + 300),
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: border),
      ),
      items: [
        PopupMenuItem(
          enabled: false,
          child: Text(
            'Notifications',
            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fg),
          ),
        ),
        _buildNotificationItem('New order received.', '10m ago', fg, muted),
        _buildNotificationItem('Server upgrade completed.', '1h ago', fg, muted),
        _buildNotificationItem('New user signed up.', '2h ago', fg, muted),
      ],
    );
  }

  PopupMenuItem _buildNotificationItem(String text, String time, Color fg, Color muted) {
    return PopupMenuItem(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(text, style: GoogleFonts.inter(fontSize: 12, color: fg)),
          const SizedBox(height: 2),
          Text(time, style: GoogleFonts.inter(fontSize: 10, color: muted)),
        ],
      ),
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

    final double width = _isCollapsed ? 64 : 240;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      width: width,
      margin: widget.isFloating ? const EdgeInsets.all(12) : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: widget.isFloating ? BorderRadius.circular(16) : BorderRadius.zero,
        border: widget.isFloating
            ? Border.all(color: borderColor)
            : Border(right: BorderSide(color: borderColor)),
        boxShadow: widget.isFloating
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                )
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header ───────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: Row(
              children: [
                // Logo
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: fgColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Icon(
                    Icons.view_in_ar_rounded,
                    size: 16,
                    color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight,
                  ),
                ),
                if (!_isCollapsed) ...[
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Acme',
                      style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fgColor),
                    ),
                  ),
                  // Bell button
                  Builder(
                    builder: (context) {
                      return IconButton(
                        icon: Icon(Icons.notifications_none_rounded, size: 18, color: mutedColor),
                        onPressed: () {
                          final RenderBox box = context.findRenderObject() as RenderBox;
                          final offset = box.localToGlobal(Offset.zero);
                          _showNotificationsMenu(context, offset);
                        },
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      );
                    },
                  ),
                  const SizedBox(width: 4),
                  // Trigger Collapse Button
                  IconButton(
                    icon: Icon(Icons.menu_open_rounded, size: 18, color: mutedColor),
                    onPressed: _toggleCollapse,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ] else ...[
                  const Spacer(),
                  // In collapsed state, clicking the trigger expands it
                  IconButton(
                    icon: Icon(Icons.menu_rounded, size: 18, color: mutedColor),
                    onPressed: _toggleCollapse,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1),

          // ── Routes body ──────────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              itemCount: _routes.length,
              itemBuilder: (context, i) {
                final route = _routes[i];
                final hasSub = route.subs != null;
                final isExpanded = _expandedSubmenus[route.id] ?? false;
                final isRouteActive = _activeRoute == route.id;

                if (_isCollapsed) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Center(
                      child: Tooltip(
                        message: route.title,
                        preferBelow: false,
                        child: InkWell(
                          onTap: () {
                            if (hasSub) {
                              _toggleSubmenu(route.id);
                            } else {
                              setState(() => _activeRoute = route.id);
                            }
                          },
                          borderRadius: BorderRadius.circular(8),
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isRouteActive ? activeBg : Colors.transparent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              route.icon,
                              size: 18,
                              color: isRouteActive ? fgColor : mutedColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Main Route Button
                    InkWell(
                      onTap: () {
                        if (hasSub) {
                          _toggleSubmenu(route.id);
                        } else {
                          setState(() {
                            _activeRoute = route.id;
                          });
                        }
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: (!hasSub && isRouteActive) ? activeBg : Colors.transparent,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(route.icon, size: 16, color: (!hasSub && isRouteActive) ? fgColor : mutedColor),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                route.title,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: (!hasSub && isRouteActive) ? FontWeight.w500 : FontWeight.normal,
                                  color: fgColor,
                                ),
                              ),
                            ),
                            if (hasSub)
                              Icon(
                                isExpanded ? Icons.keyboard_arrow_down_rounded : Icons.keyboard_arrow_right_rounded,
                                size: 14,
                                color: mutedColor,
                              ),
                          ],
                        ),
                      ),
                    ),

                    // Submenus
                    if (hasSub && isExpanded)
                      Padding(
                        padding: const EdgeInsets.only(left: 16, top: 2, bottom: 4),
                        child: Column(
                          children: route.subs!.map((sub) {
                            return InkWell(
                              onTap: () {},
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                child: Row(
                                  children: [
                                    if (sub.icon != null) ...[
                                      Icon(sub.icon, size: 12, color: mutedColor),
                                      const SizedBox(width: 6),
                                    ],
                                    Text(
                                      sub.title,
                                      style: GoogleFonts.inter(fontSize: 12, color: fgColor),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
          const Divider(height: 1),

          // ── Workspace switcher / Footer ──────────────────
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
            child: _isCollapsed
                ? Center(
                    child: PopupMenuButton<Map<String, dynamic>>(
                      tooltip: 'Switch workspace',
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
                              child: Text(team['name']!, style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                            ),
                          )
                          .toList(),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: mutedColor.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            _selectedTeam['name']!.substring(0, 1),
                            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: fgColor),
                          ),
                        ),
                      ),
                    ),
                  )
                : Row(
                    children: [
                      // Team Circle Icon
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: mutedColor.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            _selectedTeam['name']!.substring(0, 1),
                            style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.bold, color: fgColor),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Details
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _selectedTeam['name']!,
                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fgColor),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              _selectedTeam['plan']!,
                              style: GoogleFonts.inter(fontSize: 10, color: mutedColor),
                            ),
                          ],
                        ),
                      ),
                      // Dropdown switcher trigger
                      PopupMenuButton<Map<String, dynamic>>(
                        tooltip: 'Switch workspace',
                        icon: Icon(Icons.unfold_more_rounded, size: 16, color: mutedColor),
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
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
                                child: Text(team['name']!, style: GoogleFonts.inter(fontSize: 13, color: fgColor)),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
