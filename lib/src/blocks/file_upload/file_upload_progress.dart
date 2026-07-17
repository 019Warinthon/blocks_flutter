import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// FileUpload-05: Upload with File Type Restriction
///
/// Restricted upload zone that shows accepted file types as chips and
/// rejects disallowed file types with an error message.
/// Web source: blocks.so/file-upload-05
class FileUploadProgress extends StatefulWidget {
  const FileUploadProgress({
    super.key,
    this.allowedTypes = const ['PDF', 'DOC', 'DOCX', 'XLS', 'XLSX'],
    this.maxSize = '25MB',
    this.onUpload,
  });

  final List<String> allowedTypes;
  final String maxSize;
  final void Function(String fileName)? onUpload;

  @override
  State<FileUploadProgress> createState() => _FileUpload05State();
}

class _FileUpload05State extends State<FileUploadProgress> {
  _Status _status = _Status.idle;
  String? _errorMsg;
  String? _fileName;
  bool _hovering = false;

  void _simulatePick(bool allowed) {
    if (!allowed) {
      setState(() { _status = _Status.error; _errorMsg = 'File type not allowed. Please upload ${widget.allowedTypes.join(', ')}.'; });
      return;
    }
    setState(() { _status = _Status.picked; _errorMsg = null; _fileName = 'report_Q4_2024.pdf'; });
    widget.onUpload?.call(_fileName!);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    final hasError = _status == _Status.error;
    final hasPicked = _status == _Status.picked;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Upload document', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
          const SizedBox(height: 4),
          Text('Select a file from your device to upload.', style: GoogleFonts.inter(fontSize: 13, color: muted)),
          const SizedBox(height: 16),

          // Accepted types
          Wrap(
            spacing: 6, runSpacing: 6,
            children: widget.allowedTypes.map((t) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.chartIndigo.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppColors.radiusFull),
              ),
              child: Text(t, style: GoogleFonts.inter(fontSize: 11, fontWeight: FontWeight.w600, color: AppColors.chartIndigo)),
            )).toList(),
          ),
          const SizedBox(height: 14),

          // Drop zone
          MouseRegion(
            onEnter: (_) => setState(() => _hovering = true),
            onExit: (_) => setState(() => _hovering = false),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: double.infinity,
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: hasError
                    ? AppColors.destructiveLight.withValues(alpha: 0.04)
                    : hasPicked
                        ? AppColors.successBackground
                        : _hovering ? primary.withValues(alpha: 0.03) : Colors.transparent,
                borderRadius: BorderRadius.circular(AppColors.radiusMd),
                border: Border.all(
                  color: hasError ? AppColors.destructiveLight : hasPicked ? AppColors.success : _hovering ? primary : border,
                  width: _hovering || hasError || hasPicked ? 1.5 : 1,
                ),
              ),
              child: hasPicked
                  ? Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      const Icon(Icons.check_circle_rounded, size: 20, color: AppColors.success),
                      const SizedBox(width: 8),
                      Text(_fileName!, style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.successForeground)),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: () => setState(() { _status = _Status.idle; _fileName = null; }),
                        child: Icon(Icons.close_rounded, size: 16, color: AppColors.success),
                      ),
                    ])
                  : Column(children: [
                      Icon(Icons.upload_file_rounded, size: 32,
                          color: hasError ? AppColors.destructiveLight : _hovering ? primary : muted),
                      const SizedBox(height: 8),
                      Text('Click to upload or drag & drop', style: GoogleFonts.inter(fontSize: 13, color: hasError ? AppColors.destructiveLight : muted)),
                      const SizedBox(height: 2),
                      Text('Max size: ${widget.maxSize}', style: GoogleFonts.inter(fontSize: 11, color: muted)),
                    ]),
            ),
          ),

          // Error message
          if (hasError && _errorMsg != null) ...[
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.error_outline_rounded, size: 14, color: AppColors.destructiveLight),
              const SizedBox(width: 5),
              Expanded(child: Text(_errorMsg!, style: GoogleFonts.inter(fontSize: 12, color: AppColors.destructiveLight))),
            ]),
          ],

          const SizedBox(height: 16),

          // Test buttons
          Row(children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () => _simulatePick(true),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Pick allowed file', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: OutlinedButton(
                onPressed: () => _simulatePick(false),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.destructiveLight,
                  side: const BorderSide(color: AppColors.destructiveLight),
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Pick rejected file', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
              ),
            ),
          ]),
        ],
      ),
    );
  }
}

enum _Status { idle, picked, error }
