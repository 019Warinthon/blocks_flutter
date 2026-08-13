import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-04: Profile Setup Step
///
/// Onboarding step where the user sets up their name and avatar/photo.
/// Web source: blocks.so/onboarding-04
class OnboardingAccordion extends StatefulWidget {
  final bool useScaffold;
  const OnboardingAccordion({ this.useScaffold = true, super.key, this.onContinue });

  final void Function(String name)? onContinue;

  @override
  State<OnboardingAccordion> createState() => _Onboarding04State();
}

class _Onboarding04State extends State<OnboardingAccordion> {
  final _nameCtrl = TextEditingController();
  int _selectedAvatar = 0;

  static const _avatarIcons = [
    Icons.person_rounded,
    Icons.face_rounded,
    Icons.sentiment_satisfied_alt_rounded,
    Icons.tag_faces_rounded,
    Icons.emoji_emotions_rounded,
    Icons.face_2_rounded,
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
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
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    final avatarColors = [
      AppColors.chartIndigo, AppColors.chartCyan, AppColors.chartAmber,
      AppColors.chartGreen, AppColors.chartPurple, AppColors.chartRed,
    ];
    final selectedColor = avatarColors[_selectedAvatar];

    final bodyContent = SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 24),

              // Step badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: secondary,
                  borderRadius: BorderRadius.circular(AppColors.radiusFull),
                  border: Border.all(color: border),
                ),
                child: Text('Step 1 of 3', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
              ),
              const SizedBox(height: 24),

              Text('Set up your profile', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.4), textAlign: TextAlign.center),
              const SizedBox(height: 8),
              Text('Choose an avatar and enter your name.', style: GoogleFonts.inter(fontSize: 14, color: muted), textAlign: TextAlign.center),
              const SizedBox(height: 32),

              // Selected avatar preview
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 80, height: 80,
                decoration: BoxDecoration(color: selectedColor.withValues(alpha: 0.15), shape: BoxShape.circle),
                child: Icon(_avatarIcons[_selectedAvatar], size: 42, color: selectedColor),
              ),
              const SizedBox(height: 20),

              // Avatar picker
              Wrap(
                spacing: 12,
                children: List.generate(_avatarIcons.length, (i) {
                  final isSelected = i == _selectedAvatar;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedAvatar = i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      width: 48, height: 48,
                      decoration: BoxDecoration(
                        color: isSelected ? avatarColors[i].withValues(alpha: 0.15) : secondary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected ? avatarColors[i] : border,
                          width: isSelected ? 2 : 1,
                        ),
                      ),
                      child: Icon(_avatarIcons[i], size: 24, color: isSelected ? avatarColors[i] : muted),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 32),

              // Name field
              Align(alignment: Alignment.centerLeft,
                  child: Text('Your name', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg))),
              const SizedBox(height: 6),
              TextField(
                controller: _nameCtrl,
                style: GoogleFonts.inter(fontSize: 14, color: fg),
                decoration: InputDecoration(
                  hintText: 'John Doe',
                  hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                  filled: true, fillColor: inputFill,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                  enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
                  focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
                ),
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => widget.onContinue?.call(_nameCtrl.text),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text('Continue', style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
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
