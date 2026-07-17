import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Table-04: Table with Grouped Rows
///
/// Data table with rows grouped by category with collapsible group headers.
/// Web source: blocks.so/table-04
class TableGroupedRows extends StatefulWidget {
  const TableGroupedRows({super.key});

  @override
  State<TableGroupedRows> createState() => _Table04State();
}

class _Table04State extends State<TableGroupedRows> {
  final Set<String> _collapsed = {};

  static const _groups = [
    _Group(label: 'Design', color: AppColors.chartIndigo, items: [
      _Item(name: 'Brand Identity System', assignee: 'Alice Chen', priority: 'High', due: 'Feb 15'),
      _Item(name: 'Icon Library Refresh', assignee: 'Alice Chen', priority: 'Medium', due: 'Feb 22'),
      _Item(name: 'Mobile App Mockups', assignee: 'Carol White', priority: 'High', due: 'Mar 1'),
    ]),
    _Group(label: 'Engineering', color: AppColors.chartCyan, items: [
      _Item(name: 'API Gateway Setup', assignee: 'Bob Martinez', priority: 'Critical', due: 'Feb 10'),
      _Item(name: 'Auth Microservice', assignee: 'Frank Lee', priority: 'High', due: 'Feb 18'),
      _Item(name: 'Database Migration', assignee: 'Bob Martinez', priority: 'Medium', due: 'Mar 5'),
      _Item(name: 'CI/CD Pipeline', assignee: 'Frank Lee', priority: 'Low', due: 'Mar 12'),
    ]),
    _Group(label: 'Marketing', color: AppColors.chartAmber, items: [
      _Item(name: 'Q1 Campaign Launch', assignee: 'Eva Brown', priority: 'High', due: 'Feb 28'),
      _Item(name: 'SEO Audit', assignee: 'Grace Park', priority: 'Low', due: 'Mar 10'),
    ]),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    return Container(
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text('Project Tasks', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
          ),
          Divider(color: border, height: 1),

          // Column headers
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
            child: Row(children: [
              const SizedBox(width: 16),
              Expanded(flex: 4, child: Text('Task', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 2, child: Text('Assignee', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 2, child: Text('Priority', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 2, child: Text('Due date', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
            ]),
          ),
          Divider(color: border, height: 1),

          // Groups
          ..._groups.map((group) {
            final isCollapsed = _collapsed.contains(group.label);
            return Column(children: [
              // Group header
              InkWell(
                onTap: () => setState(() => isCollapsed ? _collapsed.remove(group.label) : _collapsed.add(group.label)),
                child: Container(
                  color: group.color.withValues(alpha: 0.05),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                  child: Row(children: [
                    AnimatedRotation(
                      duration: const Duration(milliseconds: 150),
                      turns: isCollapsed ? -0.25 : 0,
                      child: Icon(Icons.expand_more_rounded, size: 18, color: group.color),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 10, height: 10,
                      decoration: BoxDecoration(color: group.color, shape: BoxShape.circle),
                    ),
                    const SizedBox(width: 8),
                    Text(group.label, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: group.color)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1),
                      decoration: BoxDecoration(
                        color: group.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppColors.radiusFull),
                      ),
                      child: Text('${group.items.length}', style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: group.color)),
                    ),
                  ]),
                ),
              ),

              // Items
              if (!isCollapsed)
                ...List.generate(group.items.length, (i) {
                  final item = group.items[i];
                  final (pColor, pBg) = _priorityStyle(item.priority);
                  return Column(children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
                      child: Row(children: [
                        const SizedBox(width: 16),
                        Expanded(flex: 4, child: Row(children: [
                          Icon(Icons.check_box_outline_blank_rounded, size: 16, color: muted),
                          const SizedBox(width: 8),
                          Expanded(child: Text(item.name, style: GoogleFonts.inter(fontSize: 13, color: fg))),
                        ])),
                        Expanded(flex: 2, child: Text(item.assignee, style: GoogleFonts.inter(fontSize: 13, color: muted), overflow: TextOverflow.ellipsis)),
                        Expanded(flex: 2, child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                          decoration: BoxDecoration(color: pBg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                          child: Text(item.priority, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: pColor)),
                        )),
                        Expanded(flex: 2, child: Text(item.due, style: GoogleFonts.inter(fontSize: 13, color: muted))),
                      ]),
                    ),
                    Divider(color: border, height: 1),
                  ]);
                }),

              // Add task row
              if (!isCollapsed)
                Padding(
                  padding: const EdgeInsets.fromLTRB(32, 8, 16, 8),
                  child: Row(children: [
                    Icon(Icons.add_rounded, size: 14, color: muted),
                    const SizedBox(width: 6),
                    Text('Add task', style: GoogleFonts.inter(fontSize: 13, color: muted)),
                  ]),
                ),
              Divider(color: border, height: 1),
            ]);
          }),
        ],
      ),
    );
  }

  (Color, Color) _priorityStyle(String p) => switch (p) {
    'Critical' => (AppColors.destructiveLight, AppColors.destructiveLight.withValues(alpha: 0.1)),
    'High' => (AppColors.warningForeground, AppColors.warningBackground),
    'Medium' => (AppColors.chartIndigo, AppColors.chartIndigo.withValues(alpha: 0.1)),
    _ => (AppColors.mutedForegroundLight, AppColors.secondaryLight),
  };
}

class _Group {
  const _Group({required this.label, required this.color, required this.items});
  final String label;
  final Color color;
  final List<_Item> items;
}

class _Item {
  const _Item({required this.name, required this.assignee, required this.priority, required this.due});
  final String name, assignee, priority, due;
}
