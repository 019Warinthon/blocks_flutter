import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// FileUpload-06: Avatar / Profile Photo Upload
///
/// Circular avatar upload with preview, crop hint, and remove option.
/// Web source: blocks.so/file-upload-06
class FileUploadStatusSections extends StatefulWidget {
  const FileUploadStatusSections({super.key, this.userName = 'Alex Johnson', this.onUpload, this.onRemove});

  final String userName;
  final VoidCallback? onUpload;
  final VoidCallback? onRemove;

  @override
  State<FileUploadStatusSections> createState() => _FileUpload06State();
}

class _FileUpload06State extends State<FileUploadStatusSections> {
  bool _hasPhoto = false;
  bool _uploading = false;
  double _progress = 0;
  int _colorIndex = 0;

  static const _colors = [
    AppColors.chartIndigo, AppColors.chartCyan, AppColors.chartAmber,
    AppColors.chartGreen, AppColors.chartPurple,
  ];

  Future<void> _upload() async {
    setState(() { _uploading = true; _progress = 0; });
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 150));
      if (!mounted) return;
      setState(() => _progress = i / 10);
    }
    setState(() { _uploading = false; _hasPhoto = true; _colorIndex = (_colorIndex + 1) % _colors.length; });
    widget.onUpload?.call();
  }

  void _remove() {
    setState(() { _hasPhoto = false; });
    widget.onRemove?.call();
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

    final initials = widget.userName.split(' ').take(2).map((w) => w.isNotEmpty ? w[0] : '').join().toUpperCase();
    final avatarColor = _colors[_colorIndex];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border),
      ),
      child: Column(children: [
        Text('Profile photo', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
        const SizedBox(height: 4),
        Text('Upload a square photo for best results.', style: GoogleFonts.inter(fontSize: 13, color: muted)),
        const SizedBox(height: 24),

        // Avatar with upload overlay
        Stack(alignment: Alignment.center, children: [
          // Avatar circle
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 100, height: 100,
            decoration: BoxDecoration(
              color: avatarColor.withValues(alpha: _hasPhoto ? 0.2 : 0.1),
              shape: BoxShape.circle,
              border: Border.all(color: _hasPhoto ? avatarColor : border, width: _hasPhoto ? 3 : 1),
            ),
            child: _uploading
                ? Padding(
                    padding: const EdgeInsets.all(12),
                    child: CircularProgressIndicator(
                      value: _progress, strokeWidth: 3,
                      valueColor: AlwaysStoppedAnimation(avatarColor),
                      backgroundColor: trackColor,
                    ),
                  )
                : Center(child: Text(
                    initials,
                    style: GoogleFonts.inter(fontSize: 28, fontWeight: FontWeight.w700, color: avatarColor),
                  )),
          ),

          // Camera badge
          if (!_uploading)
            Positioned(
              bottom: 0, right: 0,
              child: GestureDetector(
                onTap: _upload,
                child: Container(
                  width: 32, height: 32,
                  decoration: BoxDecoration(
                    color: primary, shape: BoxShape.circle,
                    border: Border.all(color: cardBg, width: 2),
                  ),
                  child: Icon(Icons.camera_alt_rounded, size: 15, color: primaryFg),
                ),
              ),
            ),
        ]),
        const SizedBox(height: 20),

        // User name
        Text(widget.userName, style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
        const SizedBox(height: 4),
        Text(_hasPhoto ? 'Photo uploaded ✓' : 'No photo yet', style: GoogleFonts.inter(
          fontSize: 13, color: _hasPhoto ? AppColors.successForeground : muted, fontWeight: FontWeight.w500,
        )),

        const SizedBox(height: 20),

        // Actions
        Row(children: [
          Expanded(
            child: ElevatedButton(
              onPressed: _uploading ? null : _upload,
              style: ElevatedButton.styleFrom(
                backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                padding: const EdgeInsets.symmetric(vertical: 11),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
              ),
              child: Text(_uploading ? 'Uploading...' : 'Upload photo',
                  style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
            ),
          ),
          if (_hasPhoto) ...[
            const SizedBox(width: 10),
            OutlinedButton(
              onPressed: _remove,
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.destructiveLight,
                side: BorderSide(color: AppColors.destructiveLight.withValues(alpha: 0.5)),
                padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
              ),
              child: Text('Remove', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
            ),
          ],
        ]),

        const SizedBox(height: 14),
        Text('Recommended: square image, at least 200×200px', style: GoogleFonts.inter(fontSize: 11, color: muted), textAlign: TextAlign.center),
      ]),
    );
  }
}
