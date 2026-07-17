import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Table-01: Table with Accordion (Expandable Rows)
///
/// Data table where each row can expand to reveal additional details.
/// Web source: blocks.so/table-01
class TableAccordion extends StatefulWidget {
  const TableAccordion({super.key});

  @override
  State<TableAccordion> createState() => _Table01State();
}

class _Table01State extends State<TableAccordion> {
  final Set<int> _expanded = {};

  static const _rows = [
    _Row(id: 'INV-001', name: 'Acme Corporation', amount: r'$4,200', status: 'Paid', date: 'Jan 12, 2025',
        details: 'Product: Enterprise Plan × 12 months\nTax: \$420.00\nDiscount: 10%'),
    _Row(id: 'INV-002', name: 'Globex Industries', amount: r'$1,850', status: 'Pending', date: 'Jan 18, 2025',
        details: 'Product: Pro Plan × 6 months\nTax: \$185.00\nDiscount: None'),
    _Row(id: 'INV-003', name: 'Initech LLC', amount: r'$720', status: 'Overdue', date: 'Dec 30, 2024',
        details: 'Product: Starter Plan × 12 months\nTax: \$72.00\nDiscount: None'),
    _Row(id: 'INV-004', name: 'Umbrella Corp', amount: r'$9,600', status: 'Paid', date: 'Jan 22, 2025',
        details: 'Product: Enterprise Plan × 24 months\nTax: \$960.00\nDiscount: 20%'),
    _Row(id: 'INV-005', name: 'Soylent Green Co', amount: r'$340', status: 'Draft', date: 'Jan 25, 2025',
        details: 'Product: Free Plan upgrade\nTax: \$0.00\nDiscount: None'),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Container(
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Invoices', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
                Text('${_rows.length} invoices this month', style: GoogleFonts.inter(fontSize: 13, color: muted)),
              ])),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusMd), border: Border.all(color: border)),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Icon(Icons.add_rounded, size: 15, color: fg),
                  const SizedBox(width: 4),
                  Text('New invoice', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg)),
                ]),
              ),
            ]),
          ),
          const SizedBox(height: 16),
          Divider(color: border, height: 1),

          // Column headers
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(children: [
              SizedBox(width: 28, child: Icon(Icons.unfold_more_rounded, size: 14, color: muted)),
              Expanded(flex: 2, child: Text('Invoice', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 3, child: Text('Client', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 2, child: Text('Date', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 2, child: Text('Amount', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
              Expanded(flex: 2, child: Text('Status', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: muted))),
            ]),
          ),
          Divider(color: border, height: 1),

          // Rows
          ...List.generate(_rows.length, (i) {
            final row = _rows[i];
            final isExpanded = _expanded.contains(i);
            final (statusColor, statusBg) = _statusStyle(row.status);
            return Column(children: [
              InkWell(
                onTap: () => setState(() => isExpanded ? _expanded.remove(i) : _expanded.add(i)),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  child: Row(children: [
                    SizedBox(width: 28,
                      child: AnimatedRotation(
                        duration: const Duration(milliseconds: 200),
                        turns: isExpanded ? 0.25 : 0,
                        child: Icon(Icons.chevron_right_rounded, size: 18, color: muted),
                      ),
                    ),
                    Expanded(flex: 2, child: Text(row.id, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg))),
                    Expanded(flex: 3, child: Text(row.name, style: GoogleFonts.inter(fontSize: 13, color: fg), overflow: TextOverflow.ellipsis)),
                    Expanded(flex: 2, child: Text(row.date, style: GoogleFonts.inter(fontSize: 13, color: muted))),
                    Expanded(flex: 2, child: Text(row.amount, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg))),
                    Expanded(flex: 2, child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                      child: Text(row.status, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: statusColor)),
                    )),
                  ]),
                ),
              ),
              // Expanded detail row
              AnimatedCrossFade(
                duration: const Duration(milliseconds: 200),
                crossFadeState: isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                firstChild: const SizedBox.shrink(),
                secondChild: Container(
                  margin: const EdgeInsets.fromLTRB(48, 0, 20, 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusMd),
                  ),
                  child: Text(row.details, style: GoogleFonts.inter(fontSize: 13, color: muted, height: 1.7)),
                ),
              ),
              if (i < _rows.length - 1) Divider(color: border, height: 1),
            ]);
          }),
        ],
      ),
    );
  }

  (Color, Color) _statusStyle(String status) => switch (status) {
    'Paid' => (AppColors.successForeground, AppColors.successBackground),
    'Pending' => (AppColors.warningForeground, AppColors.warningBackground),
    'Overdue' => (AppColors.destructiveLight, AppColors.destructiveLight.withValues(alpha: 0.1)),
    _ => (AppColors.mutedForegroundLight, AppColors.secondaryLight),
  };
}

class _Row {
  const _Row({required this.id, required this.name, required this.amount, required this.status, required this.date, required this.details});
  final String id, name, amount, status, date, details;
}
