import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// FileUpload-01: Drag & Drop Zone
///
/// Simple drag-and-drop upload area with file type hints and browse button.
/// Web source: blocks.so/file-upload-01
class FileUploadPreview extends StatefulWidget {
  const FileUploadPreview({super.key, this.onFilePicked, this.accept = 'PNG, JPG, PDF up to 10MB'});

  final VoidCallback? onFilePicked;
  final String accept;

  @override
  State<FileUploadPreview> createState() => _FileUpload01State();
}

class _FileUpload01State extends State<FileUploadPreview> {
  bool _hovering = false;
  String? _fileName;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;

    return GestureDetector(
      onTap: () {
        setState(() => _fileName = 'example_file.pdf');
        widget.onFilePicked?.call();
      },
      child: MouseRegion(
        onEnter: (_) => setState(() => _hovering = true),
        onExit: (_) => setState(() => _hovering = false),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
          decoration: BoxDecoration(
            color: _hovering ? primary.withValues(alpha: 0.03) : Colors.transparent,
            borderRadius: BorderRadius.circular(AppColors.radiusXl),
            border: Border.all(
              color: _hovering ? primary : border,
              width: _hovering ? 1.5 : 1,
              style: BorderStyle.solid,
            ),
          ),
          child: _fileName != null
              ? _SuccessContent(fileName: _fileName!, fg: fg, muted: muted, primary: primary,
                  onClear: () => setState(() => _fileName = null))
              : _DropContent(accept: widget.accept, fg: fg, muted: muted, primary: primary,
                  primaryFg: primaryFg, hovering: _hovering, secondary: secondary, border: border),
        ),
      ),
    );
  }
}

class _DropContent extends StatelessWidget {
  const _DropContent({required this.accept, required this.fg, required this.muted, required this.primary,
    required this.primaryFg, required this.hovering, required this.secondary, required this.border});
  final String accept;
  final Color fg, muted, primary, primaryFg, secondary, border;
  final bool hovering;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 56, height: 56,
        decoration: BoxDecoration(
          color: hovering ? primary.withValues(alpha: 0.1) : secondary,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.cloud_upload_outlined, size: 28, color: hovering ? primary : muted),
      ),
      const SizedBox(height: 16),
      RichText(textAlign: TextAlign.center, text: TextSpan(
        style: GoogleFonts.inter(fontSize: 14, color: muted),
        children: [
          TextSpan(text: 'Click to upload', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: fg)),
          const TextSpan(text: ' or drag and drop'),
        ],
      )),
      const SizedBox(height: 6),
      Text(accept, style: GoogleFonts.inter(fontSize: 12, color: muted)),
    ]);
  }
}

class _SuccessContent extends StatelessWidget {
  const _SuccessContent({required this.fileName, required this.fg, required this.muted,
    required this.primary, required this.onClear});
  final String fileName;
  final Color fg, muted, primary;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      Container(
        width: 48, height: 48,
        decoration: const BoxDecoration(color: AppColors.successBackground, shape: BoxShape.circle),
        child: const Icon(Icons.check_rounded, size: 24, color: AppColors.success),
      ),
      const SizedBox(height: 12),
      Text(fileName, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg)),
      const SizedBox(height: 4),
      Text('File ready to upload', style: GoogleFonts.inter(fontSize: 12, color: AppColors.successForeground)),
      const SizedBox(height: 10),
      GestureDetector(
        onTap: onClear,
        child: Text('Remove', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: muted,
            decoration: TextDecoration.underline)),
      ),
    ]);
  }
}
