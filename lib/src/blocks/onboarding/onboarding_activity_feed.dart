import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Onboarding-05: Invite Team Members
///
/// Onboarding step to invite team members via email with role selection.
/// Web source: blocks.so/onboarding-05
class OnboardingActivityFeed extends StatefulWidget {
  final bool useScaffold;
  const OnboardingActivityFeed({ this.useScaffold = true, super.key, this.onInvite, this.onSkip });

  final void Function(List<String> emails)? onInvite;
  final VoidCallback? onSkip;

  @override
  State<OnboardingActivityFeed> createState() => _Onboarding05State();
}

class _Onboarding05State extends State<OnboardingActivityFeed> {
  final _emailCtrl = TextEditingController();
  final List<_Invite> _invites = [];
  String _selectedRole = 'Member';

  static const _roles = ['Admin', 'Member', 'Viewer'];

  void _addInvite() {
    final email = _emailCtrl.text.trim();
    if (email.isEmpty) return;
    setState(() {
      _invites.add(_Invite(email: email, role: _selectedRole));
      _emailCtrl.clear();
    });
  }

  void _remove(int i) => setState(() => _invites.removeAt(i));

  @override
  void dispose() {
    _emailCtrl.dispose();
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
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    final inputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppColors.radiusMd),
      borderSide: BorderSide(color: border),
    );
    final focusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppColors.radiusMd),
      borderSide: BorderSide(color: fg, width: 1.5),
    );

    final bodyContent = SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),

              // Step badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusFull), border: Border.all(color: border),
                ),
                child: Text('Step 2 of 3', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
              ),
              const SizedBox(height: 24),

              Text('Invite your team', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg, letterSpacing: -0.4)),
              const SizedBox(height: 8),
              Text('Collaborate with your team. Invite them by email.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
              const SizedBox(height: 28),

              // Email input row
              Row(children: [
                Expanded(
                  child: TextField(
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.inter(fontSize: 14, color: fg),
                    decoration: InputDecoration(
                      hintText: 'colleague@company.com',
                      hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
                      filled: true, fillColor: inputFill,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                      border: inputBorder, enabledBorder: inputBorder, focusedBorder: focusedBorder,
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Role dropdown
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
                  decoration: BoxDecoration(
                    color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusMd), border: Border.all(color: border),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedRole,
                      isDense: true,
                      style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg),
                      dropdownColor: cardBg,
                      items: _roles.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
                      onChanged: (v) => setState(() => _selectedRole = v!),
                    ),
                  ),
                ),
                const SizedBox(width: 8),

                // Add button
                SizedBox(
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _addInvite,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: const Icon(Icons.add_rounded, size: 20),
                  ),
                ),
              ]),

              // Invite list
              if (_invites.isNotEmpty) ...[
                const SizedBox(height: 16),
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: border),
                    borderRadius: BorderRadius.circular(AppColors.radiusMd),
                  ),
                  child: Column(
                    children: List.generate(_invites.length, (i) {
                      final invite = _invites[i];
                      return Column(children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Row(children: [
                            Container(
                              width: 32, height: 32,
                              decoration: BoxDecoration(color: AppColors.chartIndigo.withValues(alpha: 0.1), shape: BoxShape.circle),
                              child: const Icon(Icons.person_outline_rounded, size: 16, color: AppColors.chartIndigo),
                            ),
                            const SizedBox(width: 12),
                            Expanded(child: Text(invite.email, style: GoogleFonts.inter(fontSize: 14, color: fg))),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                              child: Text(invite.role, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted)),
                            ),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: Icon(Icons.close_rounded, size: 16, color: muted),
                              onPressed: () => _remove(i),
                              constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                              padding: EdgeInsets.zero,
                            ),
                          ]),
                        ),
                        if (i < _invites.length - 1) Divider(color: border, height: 1),
                      ]);
                    }),
                  ),
                ),
              ],

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => widget.onInvite?.call(_invites.map((e) => e.email).toList()),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text(
                    _invites.isEmpty ? 'Skip for now' : 'Send invites (${_invites.length})',
                    style: GoogleFonts.inter(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
              const SizedBox(height: 12),

              if (_invites.isNotEmpty)
                Center(
                  child: TextButton(
                    onPressed: widget.onSkip,
                    child: Text('Skip for now', style: GoogleFonts.inter(fontSize: 14, color: muted)),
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

class _Invite {
  const _Invite({required this.email, required this.role});
  final String email;
  final String role;
}
