import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-10: Multi-Step Wizard
///
/// A 3-step onboarding wizard — workspace name → invite team → done.
/// Web source: blocks.so/dialog-10
class DialogMultiStep extends StatefulWidget {
  const DialogMultiStep({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogMultiStep());

  @override
  State<DialogMultiStep> createState() => _Dialog10State();
}

class _Dialog10State extends State<DialogMultiStep> {
  int _step = 0;
  final _nameCtrl = TextEditingController(text: 'Acme Inc.');
  final _emailCtrl = TextEditingController();

  static const _steps = ['Workspace', 'Invite', 'Done'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final inputFill = isDark ? AppColors.inputDark : AppColors.inputLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return Dialog(
      backgroundColor: bg,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        side: BorderSide(color: border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Step indicator
              _StepIndicator(current: _step, steps: _steps, primary: primary, fg: fg, muted: muted, border: border),
              const SizedBox(height: 24),

              // Step content
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: _buildStep(
                  context, isDark, fg, muted, border, inputFill, primary, primaryFg, secondary,
                  key: ValueKey(_step),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStep(
    BuildContext context,
    bool isDark,
    Color fg,
    Color muted,
    Color border,
    Color inputFill,
    Color primary,
    Color primaryFg,
    Color secondary, {
    required Key key,
  }) {
    switch (_step) {
      case 0:
        return _stepWorkspace(key, fg, muted, border, inputFill, primary, primaryFg, secondary);
      case 1:
        return _stepInvite(key, fg, muted, border, inputFill, primary, primaryFg, secondary);
      default:
        return _stepDone(key, fg, muted, primary, primaryFg);
    }
  }

  Widget _stepWorkspace(Key key, Color fg, Color muted, Color border, Color inputFill, Color primary, Color primaryFg, Color secondary) {
    return Column(
      key: key,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Create your workspace', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
        const SizedBox(height: 4),
        Text("Let's start by giving your workspace a name.", style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5)),
        const SizedBox(height: 20),
        Text('Workspace name', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
        const SizedBox(height: 8),
        TextField(
          controller: _nameCtrl,
          decoration: _inputDeco('e.g. Acme Inc.', inputFill, muted, border, fg),
          style: GoogleFonts.inter(fontSize: 14, color: fg),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: fg,
                  side: BorderSide(color: border),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Cancel', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => setState(() => _step = 1),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: primaryFg,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Continue', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _stepInvite(Key key, Color fg, Color muted, Color border, Color inputFill, Color primary, Color primaryFg, Color secondary) {
    return Column(
      key: key,
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Invite your team', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
        const SizedBox(height: 4),
        Text('Add team members to collaborate.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
        const SizedBox(height: 20),
        Text('Email address', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
        const SizedBox(height: 8),
        TextField(
          controller: _emailCtrl,
          keyboardType: TextInputType.emailAddress,
          decoration: _inputDeco('colleague@company.com', inputFill, muted, border, fg),
          style: GoogleFonts.inter(fontSize: 14, color: fg),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => setState(() => _step = 0),
                style: OutlinedButton.styleFrom(
                  foregroundColor: fg,
                  side: BorderSide(color: border),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Back', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: () => setState(() => _step = 2),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: primaryFg,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Send invite', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _stepDone(Key key, Color fg, Color muted, Color primary, Color primaryFg) {
    return Column(
      key: key,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: primary,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check_rounded, size: 28, color: primaryFg),
        ),
        const SizedBox(height: 16),
        Text("You're all set!", style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg)),
        const SizedBox(height: 8),
        Text(
          'Your workspace has been created and invitations sent. Start collaborating with your team.',
          style: GoogleFonts.inter(fontSize: 14, color: muted, height: 1.5),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: primary,
              foregroundColor: primaryFg,
              elevation: 0,
              padding: const EdgeInsets.symmetric(vertical: 11),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
            ),
            child: Text('Go to workspace', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDeco(String hint, Color fill, Color muted, Color border, Color fg) =>
      InputDecoration(
        hintText: hint,
        hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
        filled: true,
        fillColor: fill,
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          borderSide: BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          borderSide: BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusMd),
          borderSide: BorderSide(color: fg, width: 1.5),
        ),
      );
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({
    required this.current,
    required this.steps,
    required this.primary,
    required this.fg,
    required this.muted,
    required this.border,
  });

  final int current;
  final List<String> steps;
  final Color primary;
  final Color fg;
  final Color muted;
  final Color border;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          // Connector line
          final stepIndex = i ~/ 2;
          return Expanded(
            child: Container(
              height: 1,
              color: stepIndex < current ? primary : border,
            ),
          );
        }
        final stepIndex = i ~/ 2;
        final isDone = stepIndex < current;
        final isActive = stepIndex == current;
        return Column(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: isDone || isActive ? primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(color: isDone || isActive ? primary : border, width: 1.5),
              ),
              child: Center(
                child: isDone
                    ? Icon(Icons.check_rounded, size: 14, color: Colors.white)
                    : Text(
                        '${stepIndex + 1}',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isActive ? Colors.white : muted,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              steps[stepIndex],
              style: GoogleFonts.inter(
                fontSize: 11,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive || isDone ? fg : muted,
              ),
            ),
          ],
        );
      }),
    );
  }
}
