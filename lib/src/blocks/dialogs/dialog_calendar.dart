import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-09: Calendar + Time Picker
///
/// Schedule a meeting — pick a date from calendar grid and a time slot.
/// Web source: blocks.so/dialog-09
class DialogCalendar extends StatefulWidget {
  const DialogCalendar({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogCalendar());

  @override
  State<DialogCalendar> createState() => _Dialog09State();
}

class _Dialog09State extends State<DialogCalendar> {
  DateTime _focusedMonth = DateTime.now();
  DateTime? _selectedDate;
  String? _selectedTime;

  static const _timeSlots = [
    '9:00 AM', '9:30 AM', '10:00 AM', '10:30 AM',
    '11:00 AM', '11:30 AM', '1:00 PM', '1:30 PM',
    '2:00 PM', '2:30 PM', '3:00 PM', '3:30 PM',
  ];

  static const _months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December',
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;

    return Dialog(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        side: BorderSide(color: border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 380),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Schedule meeting',
                style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg),
              ),
              const SizedBox(height: 4),
              Text(
                'Select a date and time for your meeting.',
                style: GoogleFonts.inter(fontSize: 14, color: muted),
              ),
              const SizedBox(height: 20),

              // Calendar
              _buildCalendar(fg, muted, border, primary, primaryFg),
              const SizedBox(height: 20),

              // Time slots
              Text(
                'Available times',
                style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: muted),
              ),
              const SizedBox(height: 10),
              _buildTimeSlots(fg, muted, border, primary, primaryFg),
              const SizedBox(height: 24),

              // Confirm button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: (_selectedDate != null && _selectedTime != null)
                      ? () => Navigator.pop(context)
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: primaryFg,
                    disabledBackgroundColor: isDark ? AppColors.secondaryDark : AppColors.borderLight,
                    elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 11),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text('Confirm', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCalendar(Color fg, Color muted, Color border, Color primary, Color primaryFg) {
    final year = _focusedMonth.year;
    final month = _focusedMonth.month;
    final firstDay = DateTime(year, month, 1);
    final daysInMonth = DateTime(year, month + 1, 0).day;
    final startWeekday = firstDay.weekday % 7; // 0=Sun

    final today = DateTime.now();

    return Column(
      children: [
        // Month navigation
        Row(
          children: [
            Expanded(
              child: Text(
                '${_months[month - 1]} $year',
                style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg),
              ),
            ),
            _NavBtn(
              icon: Icons.chevron_left,
              onTap: () => setState(() => _focusedMonth = DateTime(year, month - 1)),
              fg: fg,
            ),
            const SizedBox(width: 4),
            _NavBtn(
              icon: Icons.chevron_right,
              onTap: () => setState(() => _focusedMonth = DateTime(year, month + 1)),
              fg: fg,
            ),
          ],
        ),
        const SizedBox(height: 12),

        // Day headers
        Row(
          children: ['Su', 'Mo', 'Tu', 'We', 'Th', 'Fr', 'Sa']
              .map((d) => Expanded(
                    child: Center(
                      child: Text(d, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: muted)),
                    ),
                  ))
              .toList(),
        ),
        const SizedBox(height: 8),

        // Days grid
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 7,
            mainAxisSpacing: 4,
            crossAxisSpacing: 0,
            childAspectRatio: 1,
          ),
          itemCount: startWeekday + daysInMonth,
          itemBuilder: (_, i) {
            if (i < startWeekday) return const SizedBox();
            final day = i - startWeekday + 1;
            final date = DateTime(year, month, day);
            final isToday = date.year == today.year && date.month == today.month && date.day == today.day;
            final isSelected = _selectedDate != null &&
                date.year == _selectedDate!.year &&
                date.month == _selectedDate!.month &&
                date.day == _selectedDate!.day;
            final isPast = date.isBefore(DateTime(today.year, today.month, today.day));

            return GestureDetector(
              onTap: isPast ? null : () => setState(() => _selectedDate = date),
              child: Container(
                decoration: BoxDecoration(
                  color: isSelected ? primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Center(
                  child: Text(
                    '$day',
                    style: GoogleFonts.inter(
                      fontSize: 13,
                      fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                      color: isSelected
                          ? primaryFg
                          : isPast
                              ? muted.withValues(alpha: 0.4)
                              : isToday
                                  ? primary
                                  : fg,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildTimeSlots(Color fg, Color muted, Color border, Color primary, Color primaryFg) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: _timeSlots.map((t) {
        final isSelected = t == _selectedTime;
        return GestureDetector(
          onTap: () => setState(() => _selectedTime = t),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: isSelected ? primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppColors.radiusSm),
              border: Border.all(color: isSelected ? primary : border),
            ),
            child: Text(
              t,
              style: GoogleFonts.inter(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? primaryFg : fg,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _NavBtn extends StatelessWidget {
  const _NavBtn({required this.icon, required this.onTap, required this.fg});
  final IconData icon;
  final VoidCallback onTap;
  final Color fg;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.borderLight),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 16, color: fg),
      ),
    );
  }
}
