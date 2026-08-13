import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Form-01: Contact Form
///
/// Standard contact form with name, email, subject, and message fields.
/// Web source: blocks.so/form-01
class FormWorkspaceFields extends StatefulWidget {
  final bool useScaffold;
  const FormWorkspaceFields({ this.useScaffold = true, super.key, this.onSubmit });

  final void Function(Map<String, String> data)? onSubmit;

  @override
  State<FormWorkspaceFields> createState() => _Form01State();
}

class _Form01State extends State<FormWorkspaceFields> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _subjectCtrl = TextEditingController();
  final _msgCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _subjectCtrl.dispose();
    _msgCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      widget.onSubmit?.call({
        'name': _nameCtrl.text,
        'email': _emailCtrl.text,
        'subject': _subjectCtrl.text,
        'message': _msgCtrl.text,
      });
      setState(() => _submitted = true);
    }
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

    if (_submitted) {
      final bodyContent = Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(
              width: 64, height: 64,
              decoration: const BoxDecoration(color: AppColors.successBackground, shape: BoxShape.circle),
              child: const Icon(Icons.check_rounded, size: 34, color: AppColors.success),
            ),
            const SizedBox(height: 20),
            Text("Message sent!", style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg)),
            const SizedBox(height: 8),
            Text("We'll get back to you within 24 hours.", style: GoogleFonts.inter(fontSize: 14, color: muted)),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => setState(() { _submitted = false; _nameCtrl.clear(); _emailCtrl.clear(); _subjectCtrl.clear(); _msgCtrl.clear(); }),
              child: Text('Send another', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
            ),
          ]),
        );
        return widget.useScaffold
            ? Scaffold(
                backgroundColor: bg,
                body: bodyContent,
              )
            : bodyContent;
    }

    InputDecoration deco(String label, String hint, {int maxLines = 1}) => InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.inter(fontSize: 14, color: muted),
      hintText: hint,
      hintStyle: GoogleFonts.inter(fontSize: 14, color: muted),
      filled: true, fillColor: inputFill,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: border)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: BorderSide(color: fg, width: 1.5)),
      errorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: const BorderSide(color: AppColors.destructiveLight)),
      focusedErrorBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd), borderSide: const BorderSide(color: AppColors.destructiveLight, width: 1.5)),
    );

    final bodyContent = Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Container(
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(AppColors.radiusXl),
                border: Border.all(color: border),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Contact us', style: GoogleFonts.inter(fontSize: 22, fontWeight: FontWeight.w700, color: fg)),
                    const SizedBox(height: 4),
                    Text('We typically reply within 24 hours.', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                    const SizedBox(height: 24),

                    // Name + Email row
                    LayoutBuilder(builder: (ctx, c) {
                      final wide = c.maxWidth > 400;
                      final fields = [
                        _buildField(_nameCtrl, deco('Full name', 'John Doe'), (v) => (v?.isEmpty ?? true) ? 'Required' : null),
                        _buildField(_emailCtrl, deco('Email', 'you@example.com'), (v) => (v?.isEmpty ?? true) ? 'Required' : null, type: TextInputType.emailAddress),
                      ];
                      return wide
                          ? Row(children: [Expanded(child: fields[0]), const SizedBox(width: 12), Expanded(child: fields[1])])
                          : Column(children: [fields[0], const SizedBox(height: 14), fields[1]]);
                    }),
                    const SizedBox(height: 14),

                    _buildField(_subjectCtrl, deco('Subject', 'How can we help?'), (v) => (v?.isEmpty ?? true) ? 'Required' : null),
                    const SizedBox(height: 14),

                    TextFormField(
                      controller: _msgCtrl,
                      maxLines: 5,
                      style: GoogleFonts.inter(fontSize: 14, color: fg),
                      decoration: deco('Message', 'Tell us more about your question...'),
                      validator: (v) => (v?.isEmpty ?? true) ? 'Required' : null,
                    ),
                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                        ),
                        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                          const Icon(Icons.send_rounded, size: 16),
                          const SizedBox(width: 8),
                          Text('Send message', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600)),
                        ]),
                      ),
                    ),
                  ],
                ),
              ),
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

  Widget _buildField(
    TextEditingController ctrl,
    InputDecoration deco,
    String? Function(String?) validator, {
    TextInputType type = TextInputType.text,
  }) {
    final fg = Theme.of(context).brightness == Brightness.dark ? AppColors.foregroundDark : AppColors.foregroundLight;
    return TextFormField(
      controller: ctrl,
      keyboardType: type,
      style: GoogleFonts.inter(fontSize: 14, color: fg),
      decoration: deco,
      validator: validator,
    );
  }
}
