import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Table-05: Data Table with Pagination
///
/// Full-featured data table with column sorting, row hover, and pagination controls.
/// Web source: blocks.so/table-05
class TableData extends StatefulWidget {
  const TableData({super.key});

  @override
  State<TableData> createState() => _Table05State();
}

class _Table05State extends State<TableData> {
  static const _pageSize = 5;
  int _page = 0;
  int _sortCol = 0;
  bool _sortAsc = true;
  int? _hoveredRow;

  static const _allData = [
    _Transaction(id: '#TXN-0001', customer: 'Alice Chen', type: 'Subscription', amount: 1200, status: 'Completed', date: 'Jan 01'),
    _Transaction(id: '#TXN-0002', customer: 'Bob Martinez', type: 'One-time', amount: 450, status: 'Completed', date: 'Jan 03'),
    _Transaction(id: '#TXN-0003', customer: 'Carol White', type: 'Subscription', amount: 1200, status: 'Pending', date: 'Jan 05'),
    _Transaction(id: '#TXN-0004', customer: 'David Kim', type: 'Refund', amount: -200, status: 'Completed', date: 'Jan 07'),
    _Transaction(id: '#TXN-0005', customer: 'Eva Brown', type: 'Subscription', amount: 1200, status: 'Completed', date: 'Jan 08'),
    _Transaction(id: '#TXN-0006', customer: 'Frank Lee', type: 'One-time', amount: 890, status: 'Failed', date: 'Jan 10'),
    _Transaction(id: '#TXN-0007', customer: 'Grace Park', type: 'Subscription', amount: 1200, status: 'Completed', date: 'Jan 12'),
    _Transaction(id: '#TXN-0008', customer: 'Henry Zhang', type: 'One-time', amount: 320, status: 'Pending', date: 'Jan 14'),
    _Transaction(id: '#TXN-0009', customer: 'Iris Nguyen', type: 'Refund', amount: -450, status: 'Completed', date: 'Jan 15'),
    _Transaction(id: '#TXN-0010', customer: 'Jack Wilson', type: 'Subscription', amount: 1200, status: 'Completed', date: 'Jan 17'),
    _Transaction(id: '#TXN-0011', customer: 'Karen Liu', type: 'One-time', amount: 175, status: 'Pending', date: 'Jan 19'),
    _Transaction(id: '#TXN-0012', customer: 'Leo Torres', type: 'Subscription', amount: 1200, status: 'Failed', date: 'Jan 21'),
  ];

  List<_Transaction> get _sorted {
    final list = [..._allData];
    list.sort((a, b) {
      int cmp = switch (_sortCol) {
        0 => a.id.compareTo(b.id),
        1 => a.customer.compareTo(b.customer),
        2 => a.type.compareTo(b.type),
        3 => a.amount.compareTo(b.amount),
        _ => 0,
      };
      return _sortAsc ? cmp : -cmp;
    });
    return list;
  }

  List<_Transaction> get _pageData {
    final sorted = _sorted;
    final start = _page * _pageSize;
    return sorted.skip(start).take(_pageSize).toList();
  }

  int get _totalPages => (_allData.length / _pageSize).ceil();

  void _sort(int col) => setState(() {
    if (_sortCol == col) { _sortAsc = !_sortAsc; } else { _sortCol = col; _sortAsc = true; }
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    Widget sortHeader(String label, int col, {int flex = 1, CrossAxisAlignment align = CrossAxisAlignment.start}) {
      final active = _sortCol == col;
      return Expanded(
        flex: flex,
        child: GestureDetector(
          onTap: () => _sort(col),
          child: Row(children: [
            Flexible(
              child: Text(
                label,
                style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: active ? fg : muted),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 2),
            Icon(
              active ? (_sortAsc ? Icons.arrow_upward_rounded : Icons.arrow_downward_rounded) : Icons.unfold_more_rounded,
              size: 13, color: active ? fg : muted,
            ),
          ]),
        ),
      );
    }

    final rows = _pageData;

    return Container(
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Transactions', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
                Text('${_allData.length} total records', style: GoogleFonts.inter(fontSize: 13, color: muted)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusMd), border: Border.all(color: border)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.download_rounded, size: 14, color: muted),
                  const SizedBox(width: 4),
                  Text('Export', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
                ]),
              ),
            ]),
          ),
          Divider(color: border, height: 1),

          // Column headers
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(children: [
              sortHeader('ID', 0, flex: 2),
              sortHeader('Customer', 1, flex: 3),
              sortHeader('Type', 2, flex: 2),
              sortHeader('Amount', 3, flex: 2),
              Expanded(flex: 2, child: Text('Status', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 1, child: Text('Date', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
            ]),
          ),
          Divider(color: border, height: 1),

          // Data rows
          ...List.generate(rows.length, (i) {
            final tx = rows[i];
            final globalIdx = _page * _pageSize + i;
            final isHovered = _hoveredRow == globalIdx;
            final (statusColor, statusBg) = _statusStyle(tx.status);

            return Column(children: [
              MouseRegion(
                onEnter: (_) => setState(() => _hoveredRow = globalIdx),
                onExit: (_) => setState(() => _hoveredRow = null),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 100),
                  color: isHovered ? primary.withValues(alpha: 0.04) : Colors.transparent,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(children: [
                      Expanded(flex: 2, child: Text(tx.id, style: GoogleFonts.inter(fontSize: 12, color: muted, fontWeight: FontWeight.w500))),
                      Expanded(flex: 3, child: Text(tx.customer, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg))),
                      Expanded(flex: 2, child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                        child: Text(tx.type, style: GoogleFonts.inter(fontSize: 12, color: muted, fontWeight: FontWeight.w500)),
                      )),
                      Expanded(flex: 2, child: Text(
                        tx.amount >= 0 ? '\$${tx.amount.abs()}' : '-\$${tx.amount.abs()}',
                        style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600,
                            color: tx.amount < 0 ? AppColors.destructiveLight : fg),
                      )),
                      Expanded(flex: 2, child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                        child: Text(tx.status, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: statusColor)),
                      )),
                      Expanded(flex: 1, child: Text(tx.date, style: GoogleFonts.inter(fontSize: 12, color: muted))),
                    ]),
                  ),
                ),
              ),
              if (i < rows.length - 1) Divider(color: border, height: 1),
            ]);
          }),

          // Pagination footer
          Divider(color: border, height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(children: [
              Expanded(
                child: Text(
                  'Page ${_page + 1} of $_totalPages · Showing ${_page * _pageSize + 1}–${(_page * _pageSize + rows.length)} of ${_allData.length}',
                  style: GoogleFonts.inter(fontSize: 13, color: muted),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 12),
              _PageButton(
                icon: Icons.chevron_left_rounded,
                enabled: _page > 0,
                onTap: () => setState(() => _page--),
                border: border, fg: fg, secondary: secondary,
              ),
              const SizedBox(width: 4),
              ...List.generate(_totalPages, (i) {
                final isActive = i == _page;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: GestureDetector(
                    onTap: () => setState(() => _page = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 100),
                      width: 32, height: 32,
                      decoration: BoxDecoration(
                        color: isActive ? primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppColors.radiusMd),
                        border: Border.all(color: isActive ? primary : border),
                      ),
                      child: Center(child: Text('${i + 1}', style: GoogleFonts.inter(
                        fontSize: 13, fontWeight: FontWeight.w500,
                        color: isActive ? primaryFg : fg,
                      ))),
                    ),
                  ),
                );
              }),
              const SizedBox(width: 4),
              _PageButton(
                icon: Icons.chevron_right_rounded,
                enabled: _page < _totalPages - 1,
                onTap: () => setState(() => _page++),
                border: border, fg: fg, secondary: secondary,
              ),
            ]),
          ),
        ],
      ),
    );
  }

  (Color, Color) _statusStyle(String s) => switch (s) {
    'Completed' => (AppColors.successForeground, AppColors.successBackground),
    'Pending' => (AppColors.warningForeground, AppColors.warningBackground),
    'Failed' => (AppColors.destructiveLight, AppColors.destructiveLight.withValues(alpha: 0.1)),
    _ => (AppColors.mutedForegroundLight, AppColors.secondaryLight),
  };
}

class _PageButton extends StatelessWidget {
  const _PageButton({required this.icon, required this.enabled, required this.onTap,
    required this.border, required this.fg, required this.secondary});
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final Color border, fg, secondary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 32, height: 32,
        decoration: BoxDecoration(
          color: enabled ? Colors.transparent : secondary,
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          border: Border.all(color: border),
        ),
        child: Icon(icon, size: 18, color: enabled ? fg : border),
      ),
    );
  }
}

class _Transaction {
  const _Transaction({required this.id, required this.customer, required this.type,
    required this.amount, required this.status, required this.date});
  final String id, customer, type, status, date;
  final int amount;
}
