import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// FileUpload-02: Upload with Progress
///
/// File upload with an animated progress bar and state machine (idle → uploading → done/error).
/// Web source: blocks.so/file-upload-02
class FileUploadSimple extends StatefulWidget {
  const FileUploadSimple({super.key});

  @override
  State<FileUploadSimple> createState() => _FileUpload02State();
}

class _FileUpload02State extends State<FileUploadSimple> {
  _State _state = _State.idle;
  double _progress = 0;

  Future<void> _startUpload() async {
    setState(() { _state = _State.uploading; _progress = 0; });
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 200));
      if (!mounted) return;
      setState(() => _progress = i / 10);
    }
    setState(() => _state = _State.done);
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
    final trackColor = isDark ? AppColors.secondaryDark : AppColors.borderLight;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: border),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: AppColors.chartIndigo.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(AppColors.radiusMd),
              ),
              child: const Icon(Icons.insert_drive_file_rounded, size: 20, color: AppColors.chartIndigo),
            ),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('design_system_v2.fig', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: fg)),
              Text('4.2 MB', style: GoogleFonts.inter(fontSize: 12, color: muted)),
            ])),

            // Status icon
            if (_state == _State.done)
              Container(
                width: 28, height: 28,
                decoration: const BoxDecoration(color: AppColors.successBackground, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded, size: 15, color: AppColors.success),
              )
            else if (_state == _State.uploading)
              SizedBox(
                width: 24, height: 24,
                child: CircularProgressIndicator(
                  value: _progress, strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation(primary),
                  backgroundColor: trackColor,
                ),
              )
            else
              IconButton(
                icon: Icon(Icons.close_rounded, size: 18, color: muted),
                onPressed: () {},
                constraints: const BoxConstraints(minWidth: 28, minHeight: 28),
                padding: EdgeInsets.zero,
              ),
          ]),

          if (_state == _State.uploading) ...[
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(AppColors.radiusFull),
              child: LinearProgressIndicator(
                value: _progress, minHeight: 5,
                backgroundColor: trackColor,
                valueColor: AlwaysStoppedAnimation(primary),
              ),
            ),
            const SizedBox(height: 6),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Uploading...', style: GoogleFonts.inter(fontSize: 12, color: muted)),
              Text('${(_progress * 100).toInt()}%', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: fg)),
            ]),
          ],

          if (_state == _State.done) ...[
            const SizedBox(height: 8),
            Text('Upload complete', style: GoogleFonts.inter(fontSize: 12, color: AppColors.successForeground, fontWeight: FontWeight.w500)),
          ],

          if (_state == _State.idle) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _startUpload,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 11),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Icon(Icons.upload_rounded, size: 16),
                  const SizedBox(width: 6),
                  Text('Upload file', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                ]),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

enum _State { idle, uploading, done }
