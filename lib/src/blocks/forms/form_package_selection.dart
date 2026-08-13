import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Form-04: Survey / Feedback Form
///
/// Multi-section feedback form with star rating, radio questions, and open text.
/// Web source: blocks.so/form-04
class FormPackageSelection extends StatefulWidget {
  final bool useScaffold;
  const FormPackageSelection({ this.useScaffold = true, super.key, this.onSubmit });

  final void Function(Map<String, dynamic> data)? onSubmit;

  @override
  State<FormPackageSelection> createState() => _Form04State();
}

class _Form04State extends State<FormPackageSelection> {
  int _rating = 0;
  String _recommend = '';
  final _feedbackCtrl = TextEditingController();
  final List<String> _features = [];
  bool _submitted = false;

  static const _featureOptions = ['UI Blocks', 'Dark Mode', 'Responsiveness', 'Documentation', 'Performance'];
  static const _recommendOptions = ['Definitely', 'Probably', 'Not sure', 'Probably not', 'Definitely not'];

  @override
  void dispose() {
    _feedbackCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.backgroundDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputBackgroundLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    if (_submitted) {
      final bodyContent = Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Container(
            width: 64, height: 64,
            decoration: const BoxDecoration(color: AppColors.successBackground, shape: BoxShape.circle),
            child: const Icon(Icons.favorite_rounded, size: 32, color: AppColors.success),
          ),
          const SizedBox(height: 20),
          Text('Thank you! 🎉', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg)),
          const SizedBox(height: 8),
          Text('Your feedback helps us improve.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
        ]));
        return widget.useScaffold
            ? Scaffold(
                backgroundColor: bg,
                body: bodyContent,
              )
            : bodyContent;
    }

    Widget section(String title, String? subtitle, Widget child) => Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600, color: fg)),
        if (subtitle != null) ...[
          const SizedBox(height: 3),
          Text(subtitle, style: GoogleFonts.inter(fontSize: 13, color: muted)),
        ],
        const SizedBox(height: 16),
        child,
      ]),
    );

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Share your feedback', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg)),
                const SizedBox(height: 4),
                Text('Help us improve Blocks by answering a few quick questions.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                const SizedBox(height: 24),

                // Star rating
                section('Overall experience', 'How would you rate Blocks overall?',
                  Row(children: List.generate(5, (i) {
                    final filled = i < _rating;
                    return GestureDetector(
                      onTap: () => setState(() => _rating = i + 1),
                      child: AnimatedScale(
                        scale: filled ? 1.1 : 1.0,
                        duration: const Duration(milliseconds: 100),
                        child: Icon(
                          filled ? Icons.star_rounded : Icons.star_outline_rounded,
                          size: 36,
                          color: filled ? AppColors.chartAmber : muted,
                        ),
                      ),
                    );
                  })),
                ),

                // Feature checkboxes
                section('What did you love?', 'Select all that apply.',
                  Wrap(
                    spacing: 8, runSpacing: 8,
                    children: _featureOptions.map((f) {
                      final isSelected = _features.contains(f);
                      return GestureDetector(
                        onTap: () => setState(() => isSelected ? _features.remove(f) : _features.add(f)),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                          decoration: BoxDecoration(
                            color: isSelected ? primary : secondary,
                            borderRadius: BorderRadius.circular(AppColors.radiusFull),
                            border: Border.all(color: isSelected ? primary : border),
                          ),
                          child: Text(f, style: GoogleFonts.inter(
                            fontSize: 13, fontWeight: FontWeight.w500,
                            color: isSelected ? primaryFg : fg,
                          )),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Would you recommend?
                section('Would you recommend Blocks?', null,
                  Column(
                    children: _recommendOptions.map((opt) {
                      final isSelected = _recommend == opt;
                      return GestureDetector(
                        onTap: () => setState(() => _recommend = opt),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                          decoration: BoxDecoration(
                            color: isSelected ? primary : secondary,
                            borderRadius: BorderRadius.circular(AppColors.radiusMd),
                            border: Border.all(color: isSelected ? primary : border),
                          ),
                          child: Row(children: [
                            Container(
                              width: 16, height: 16,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: isSelected ? primaryFg : Colors.transparent,
                                border: Border.all(color: isSelected ? primaryFg : muted, width: 1.5),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(opt, style: GoogleFonts.inter(
                              fontSize: 14, fontWeight: FontWeight.w500,
                              color: isSelected ? primaryFg : fg,
                            )),
                          ]),
                        ),
                      );
                    }).toList(),
                  ),
                ),

                // Open text
                section('Anything else?', 'Additional comments or suggestions.',
                  TextField(
                    controller: _feedbackCtrl,
                    maxLines: 4,
                    style: GoogleFonts.inter(fontSize: 14, color: fg),
                    decoration: InputDecoration(
                      hintText: 'Your thoughts here...',
                      hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                      filled: true, fillColor: inputFill,
                      contentPadding: const EdgeInsets.all(14),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
                    ),
                  ),
                ),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _rating == 0 ? null : () {
                      widget.onSubmit?.call({'rating': _rating, 'features': _features, 'recommend': _recommend, 'feedback': _feedbackCtrl.text});
                      setState(() => _submitted = true);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                      disabledBackgroundColor: isDark ? AppColors.secondaryDark : AppColors.borderLight,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Submit feedback', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
        return widget.useScaffold
            ? Scaffold(
                backgroundColor: bg,
                body: bodyContent,
              )
            : bodyContent;
  }
}
