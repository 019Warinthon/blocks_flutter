import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Login-09: Signup with Role Selection
///
/// Registration form with role/persona selection cards (Developer, Designer, Manager).
/// Web source: blocks.so/login-09
class LoginRoleSelection extends StatefulWidget {
  final bool useScaffold;
  const LoginRoleSelection({ this.useScaffold = true, super.key, this.onSignUp });

  final void Function(String name, String email, String role)? onSignUp;

  @override
  State<LoginRoleSelection> createState() => _Login09State();
}

class _Login09State extends State<LoginRoleSelection> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  String? _selectedRole;

  static const _roles = [
    _Role(id: 'developer', icon: Icons.code_rounded, label: 'Developer', description: 'I build and ship products'),
    _Role(id: 'designer', icon: Icons.palette_rounded, label: 'Designer', description: 'I create UI/UX experiences'),
    _Role(id: 'manager', icon: Icons.bar_chart_rounded, label: 'Manager', description: 'I lead teams and projects'),
    _Role(id: 'founder', icon: Icons.rocket_launch_rounded, label: 'Founder', description: 'I run my own company'),
  ];

  @override
  void dispose() {
    _nameCtrl.dispose();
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

    InputDecoration deco(String hint) => InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
          filled: true, fillColor: inputFill,
          contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
          focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
        );

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(child: Column(children: [
                  Container(
                    width: 40, height: 40,
                    decoration: BoxDecoration(color: primary, borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    child: Icon(Icons.grid_view_rounded, size: 22, color: primaryFg),
                  ),
                  const SizedBox(height: 20),
                  Text('Join Blocks', style: GoogleFonts.inter(fontSize: 24, fontWeight: FontWeight.w700, color: fg)),
                  const SizedBox(height: 8),
                  Text('Create your account and tell us your role', style: GoogleFonts.inter(fontSize: 14, color: muted), textAlign: TextAlign.center),
                ])),
                const SizedBox(height: 32),

                // Name
                Text('Full name', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                const SizedBox(height: 6),
                TextField(controller: _nameCtrl, style: GoogleFonts.inter(fontSize: 14, color: fg), decoration: deco('John Doe')),
                const SizedBox(height: 16),

                // Email
                Text('Email', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                const SizedBox(height: 6),
                TextField(controller: _emailCtrl, keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.inter(fontSize: 14, color: fg), decoration: deco('you@example.com')),
                const SizedBox(height: 20),

                // Role selection
                Text('What best describes you?', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
                const SizedBox(height: 10),
                GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  childAspectRatio: 2.4,
                  children: _roles.map((role) {
                    final isSelected = _selectedRole == role.id;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedRole = role.id),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        decoration: BoxDecoration(
                          color: isSelected ? primary : Colors.transparent,
                          borderRadius: BorderRadius.circular(AppColors.radiusMd),
                          border: Border.all(color: isSelected ? primary : border, width: 1.5),
                        ),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        child: Row(children: [
                          Container(
                            width: 28, height: 28,
                            decoration: BoxDecoration(
                              color: isSelected ? Colors.white.withValues(alpha: 0.15) : secondary,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Icon(role.icon, size: 15, color: isSelected ? primaryFg : fg),
                          ),
                          const SizedBox(width: 8),
                          Expanded(child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(role.label, style: GoogleFonts.inter(
                                  fontSize: 13, fontWeight: FontWeight.w600,
                                  color: isSelected ? primaryFg : fg)),
                              Text(role.description, style: GoogleFonts.inter(
                                  fontSize: 10, color: isSelected ? primaryFg.withValues(alpha: 0.7) : muted),
                                overflow: TextOverflow.ellipsis),
                            ],
                          )),
                        ]),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // Submit
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _selectedRole != null
                        ? () => widget.onSignUp?.call(_nameCtrl.text, _emailCtrl.text, _selectedRole!)
                        : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                      disabledBackgroundColor: isDark ? AppColors.secondaryDark : AppColors.borderLight,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                    ),
                    child: Text('Create account', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                  ),
                ),
                const SizedBox(height: 20),

                Center(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text('Already have an account? ', style: GoogleFonts.inter(fontSize: 13, color: muted)),
                  GestureDetector(onTap: () {},
                      child: Text('Sign in', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: fg))),
                ])),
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

class _Role {
  const _Role({required this.id, required this.icon, required this.label, required this.description});
  final String id;
  final IconData icon;
  final String label;
  final String description;
}
