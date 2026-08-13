import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Table-03: Table with Filters
///
/// Data table with search input, status filter chips, and column sorting.
/// Web source: blocks.so/table-03
class TableFilters extends StatefulWidget {
  const TableFilters({super.key});

  @override
  State<TableFilters> createState() => _Table03State();
}

class _Table03State extends State<TableFilters> {
  String _search = '';
  String _statusFilter = 'All';
  int _sortCol = 0;
  bool _sortAsc = true;

  static const _allStatuses = ['All', 'Active', 'Inactive', 'Trial'];

  static const _allRows = [
    _Project(name: 'Acme Redesign', owner: 'Alice Chen', status: 'Active', updated: '2 hours ago', tasks: 24),
    _Project(name: 'Mobile App v2', owner: 'Bob Martinez', status: 'Active', updated: '5 hours ago', tasks: 58),
    _Project(name: 'API Integration', owner: 'Carol White', status: 'Trial', updated: 'Yesterday', tasks: 12),
    _Project(name: 'Design System', owner: 'David Kim', status: 'Active', updated: '3 days ago', tasks: 90),
    _Project(name: 'Legacy Migration', owner: 'Eva Brown', status: 'Inactive', updated: 'Last week', tasks: 7),
    _Project(name: 'Analytics Dashboard', owner: 'Frank Lee', status: 'Active', updated: '1 hour ago', tasks: 33),
    _Project(name: 'Customer Portal', owner: 'Grace Park', status: 'Trial', updated: '4 days ago', tasks: 19),
  ];

  List<_Project> get _filtered {
    var list = _allRows.where((r) {
      final matchSearch = _search.isEmpty || r.name.toLowerCase().contains(_search.toLowerCase()) || r.owner.toLowerCase().contains(_search.toLowerCase());
      final matchStatus = _statusFilter == 'All' || r.status == _statusFilter;
      return matchSearch && matchStatus;
    }).toList();

    list.sort((a, b) {
      int cmp = switch (_sortCol) {
        0 => a.name.compareTo(b.name),
        1 => a.owner.compareTo(b.owner),
        2 => a.tasks.compareTo(b.tasks),
        _ => 0,
      };
      return _sortAsc ? cmp : -cmp;
    });
    return list;
  }

  void _sort(int col) => setState(() {
    if (_sortCol == col) {
      _sortAsc = !_sortAsc;
    } else {
      _sortCol = col;
      _sortAsc = true;
    }
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputBackgroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    final rows = _filtered;

    Widget sortHeader(String label, int col, {int flex = 1}) => Expanded(
      flex: flex,
      child: GestureDetector(
        onTap: () => _sort(col),
        child: Row(children: [
          Flexible(
            child: Text(
              label,
              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 2),
          Icon(
            _sortCol == col ? (_sortAsc ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded) : Icons.unfold_more_rounded,
            size: 13, color: _sortCol == col ? fg : muted,
          ),
        ]),
      ),
    );

    return Container(
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Toolbar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Expanded(child: TextField(
                    onChanged: (v) => setState(() => _search = v),
                    style: GoogleFonts.inter(fontSize: 14, color: fg),
                    decoration: InputDecoration(
                      hintText: 'Search projects...',
                      hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                      prefixIcon: Icon(Icons.search_rounded, size: 18, color: muted),
                      filled: true, fillColor: inputFill,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
                    ),
                  )),
                ]),
                const SizedBox(height: 12),
                // Status filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _allStatuses.map((s) {
                      final isActive = _statusFilter == s;
                      return GestureDetector(
                        onTap: () => setState(() => _statusFilter = s),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: isActive ? primary : secondary,
                            borderRadius: BorderRadius.circular(AppColors.radiusFull),
                            border: Border.all(color: isActive ? primary : border),
                          ),
                          child: Text(s, style: GoogleFonts.inter(
                            fontSize: 13, fontWeight: FontWeight.w500,
                            color: isActive ? (isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight) : fg,
                          )),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Divider(color: border, height: 1),

          // Column headers
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(children: [
              sortHeader('Project', 0, flex: 3),
              sortHeader('Owner', 1, flex: 2),
              Expanded(flex: 2, child: Text('Updated', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              sortHeader('Tasks', 2, flex: 1),
              Expanded(flex: 2, child: Text('Status', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
            ]),
          ),
          Divider(color: border, height: 1),

          // Rows
          if (rows.isEmpty)
            Padding(
              padding: const EdgeInsets.all(32),
              child: Center(child: Column(children: [
                Icon(Icons.search_off_rounded, size: 36, color: muted),
                const SizedBox(height: 8),
                Text('No results found', style: GoogleFonts.inter(fontSize: 14, color: muted)),
              ])),
            )
          else
            ...List.generate(rows.length, (i) {
              final row = rows[i];
              final (statusColor, statusBg) = _statusStyle(row.status);
              return Column(children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  child: Row(children: [
                    Expanded(flex: 3, child: Text(row.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg))),
                    Expanded(flex: 2, child: Text(row.owner, style: GoogleFonts.inter(fontSize: 13, color: muted), overflow: TextOverflow.ellipsis)),
                    Expanded(flex: 2, child: Text(row.updated, style: GoogleFonts.inter(fontSize: 13, color: muted))),
                    Expanded(flex: 1, child: Text('${row.tasks}', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg))),
                    Expanded(flex: 2, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                      child: Text(row.status, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: statusColor)),
                    )),
                  ]),
                ),
                if (i < rows.length - 1) Divider(color: border, height: 1),
              ]);
            }),

          // Footer
          Divider(color: border, height: 1),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('${rows.length} of ${_allRows.length} projects', style: GoogleFonts.inter(fontSize: 12, color: muted)),
          ),
        ],
      ),
    );
  }

  (Color, Color) _statusStyle(String s) => switch (s) {
    'Active' => (AppColors.successForeground, AppColors.successBackground),
    'Inactive' => (AppColors.mutedForegroundLight, AppColors.secondaryLight),
    'Trial' => (AppColors.warningForeground, AppColors.warningBackground),
    _ => (AppColors.mutedForegroundLight, AppColors.secondaryLight),
  };
}

class _Project {
  const _Project({required this.name, required this.owner, required this.status, required this.updated, required this.tasks});
  final String name, owner, status, updated;
  final int tasks;
}
