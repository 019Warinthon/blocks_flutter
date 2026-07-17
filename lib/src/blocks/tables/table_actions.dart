import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Table-02: Table with Actions
///
/// Data table with row-level action menus (edit, duplicate, delete).
/// Web source: blocks.so/table-02
class TableActions extends StatefulWidget {
  const TableActions({super.key, this.onEdit, this.onDelete});

  final void Function(String id)? onEdit;
  final void Function(String id)? onDelete;

  @override
  State<TableActions> createState() => _Table02State();
}

class _Table02State extends State<TableActions> {
  final Set<int> _selected = {};
  final List<_Member> _members = [
    _Member(id: 'm1', name: 'Alice Chen', email: 'alice@company.com', role: 'Admin', joined: 'Jan 5, 2025', avatar: AppColors.chartIndigo),
    _Member(id: 'm2', name: 'Bob Martinez', email: 'bob@company.com', role: 'Developer', joined: 'Jan 8, 2025', avatar: AppColors.chartCyan),
    _Member(id: 'm3', name: 'Carol White', email: 'carol@company.com', role: 'Designer', joined: 'Jan 10, 2025', avatar: AppColors.chartAmber),
    _Member(id: 'm4', name: 'David Kim', email: 'david@company.com', role: 'Marketing', joined: 'Jan 14, 2025', avatar: AppColors.chartGreen),
    _Member(id: 'm5', name: 'Eva Brown', email: 'eva@company.com', role: 'Sales', joined: 'Jan 18, 2025', avatar: AppColors.chartPurple),
  ];

  bool get _allSelected => _selected.length == _members.length;

  void _toggleAll() => setState(() => _allSelected ? _selected.clear() : _selected.addAll(List.generate(_members.length, (i) => i)));

  void _delete(int i) => setState(() { _selected.remove(i); _members.removeAt(i); });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;

    Widget headerCell(String label, {int flex = 1}) => Expanded(
      flex: flex,
      child: Text(label, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted)),
    );

    return Container(
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Toolbar
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(child: Text('Team Members', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg))),
              if (_selected.isNotEmpty) ...[
                Text('${_selected.length} selected', style: GoogleFonts.inter(fontSize: 13, color: muted)),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  icon: const Icon(Icons.delete_outline_rounded, size: 15),
                  label: Text('Delete', style: GoogleFonts.inter(fontSize: 13)),
                  onPressed: () {
                    final toDelete = _selected.toList()..sort((a, b) => b.compareTo(a));
                    for (final i in toDelete) { _delete(i); }
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.destructiveLight,
                    side: BorderSide(color: AppColors.destructiveLight.withValues(alpha: 0.5)),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                ),
              ],
            ]),
          ),
          Divider(color: border, height: 1),

          // Header row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(children: [
              SizedBox(width: 36,
                child: Checkbox(
                  value: _allSelected,
                  tristate: _selected.isNotEmpty && !_allSelected,
                  onChanged: (_) => _toggleAll(),
                  activeColor: primary,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
              ),
              headerCell('Name', flex: 3),
              headerCell('Role', flex: 2),
              headerCell('Joined', flex: 2),
              const SizedBox(width: 36),
            ]),
          ),
          Divider(color: border, height: 1),

          // Data rows
          ...List.generate(_members.length, (i) {
            final m = _members[i];
            final isSelected = _selected.contains(i);
            return Column(children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 100),
                color: isSelected ? primary.withValues(alpha: 0.05) : Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  child: Row(children: [
                    SizedBox(width: 36,
                      child: Checkbox(
                        value: isSelected,
                        onChanged: (_) => setState(() => isSelected ? _selected.remove(i) : _selected.add(i)),
                        activeColor: primary,
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                      ),
                    ),
                    Expanded(flex: 3, child: Row(children: [
                      Container(
                        width: 32, height: 32,
                        decoration: BoxDecoration(color: m.avatar.withValues(alpha: 0.15), shape: BoxShape.circle),
                        child: Center(child: Text(m.name[0], style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: m.avatar))),
                      ),
                      const SizedBox(width: 10),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(m.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
                        Text(m.email, style: GoogleFonts.inter(fontSize: 11, color: muted), overflow: TextOverflow.ellipsis),
                      ])),
                    ])),
                    Expanded(flex: 2, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                      child: Text(m.role, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
                    )),
                    Expanded(flex: 2, child: Text(m.joined, style: GoogleFonts.inter(fontSize: 13, color: muted))),
                    SizedBox(width: 36,
                      child: PopupMenuButton<String>(
                        icon: Icon(Icons.more_horiz_rounded, size: 18, color: muted),
                        color: cardBg,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), side: BorderSide(color: border)),
                        onSelected: (v) {
                          if (v == 'edit') widget.onEdit?.call(m.id);
                          if (v == 'delete') _delete(i);
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(value: 'edit', child: Row(children: [Icon(Icons.edit_outlined, size: 15, color: muted), const SizedBox(width: 8), Text('Edit', style: GoogleFonts.inter(fontSize: 13, color: fg))])),
                          PopupMenuItem(value: 'duplicate', child: Row(children: [Icon(Icons.copy_outlined, size: 15, color: muted), const SizedBox(width: 8), Text('Duplicate', style: GoogleFonts.inter(fontSize: 13, color: fg))])),
                          const PopupMenuDivider(),
                          PopupMenuItem(value: 'delete', child: Row(children: [const Icon(Icons.delete_outline_rounded, size: 15, color: AppColors.destructiveLight), const SizedBox(width: 8), Text('Delete', style: GoogleFonts.inter(fontSize: 13, color: AppColors.destructiveLight))])),
                        ],
                      ),
                    ),
                  ]),
                ),
              ),
              if (i < _members.length - 1) Divider(color: border, height: 1),
            ]);
          }),
        ],
      ),
    );
  }
}

class _Member {
  const _Member({required this.id, required this.name, required this.email, required this.role, required this.joined, required this.avatar});
  final String id, name, email, role, joined;
  final Color avatar;
}
