import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// Dialog-11: Avatar Upload
///
/// Crop and upload a profile avatar with preview.
/// Web source: blocks.so/dialog-11
class DialogAvatarUpload extends StatefulWidget {
  const DialogAvatarUpload({super.key});

  static Future<void> show(BuildContext context) =>
      showDialog(context: context, builder: (_) => const DialogAvatarUpload());

  @override
  State<DialogAvatarUpload> createState() => _Dialog11State();
}

class _Dialog11State extends State<DialogAvatarUpload> {
  final bool _isDragging = false;
  String? _imagePath; // In a real app, use image_picker
  bool _isUploading = false;
  double _uploadProgress = 0;

  Future<void> _simulateUpload() async {
    setState(() {
      _isUploading = true;
      _uploadProgress = 0;
    });
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(const Duration(milliseconds: 80));
      if (mounted) setState(() => _uploadProgress = i / 10);
    }
    if (mounted) {
      setState(() {
        _isUploading = false;
        _imagePath = 'demo'; // simulate success
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.cardDark : AppColors.backgroundLight;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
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
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Update profile picture',
                    style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: fg),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(Icons.close, size: 18, color: muted),
                    style: IconButton.styleFrom(minimumSize: const Size(28, 28), padding: EdgeInsets.zero),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Upload a square image for best results.',
                style: GoogleFonts.inter(fontSize: 14, color: muted),
              ),
              const SizedBox(height: 20),

              // Current avatar preview + upload zone
              Center(
                child: Column(
                  children: [
                    // Avatar preview
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: secondary,
                            border: Border.all(color: border, width: 2),
                          ),
                          child: ClipOval(
                            child: _imagePath == 'demo'
                                ? _DemoAvatar()
                                : Icon(Icons.person_rounded, size: 48, color: muted),
                          ),
                        ),
                        if (_isUploading)
                          SizedBox(
                            width: 96,
                            height: 96,
                            child: CircularProgressIndicator(
                              value: _uploadProgress,
                              strokeWidth: 3,
                              color: primary,
                              backgroundColor: border,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Drop zone
                    GestureDetector(
                      onTap: _isUploading ? null : _simulateUpload,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 24),
                        decoration: BoxDecoration(
                          color: _isDragging
                              ? primary.withValues(alpha: 0.05)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(AppColors.radiusMd),
                          border: Border.all(
                            color: _isDragging ? primary : border,
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: isDark ? AppColors.secondaryDark : AppColors.secondaryLight,
                                borderRadius: BorderRadius.circular(AppColors.radiusMd),
                                border: Border.all(color: border),
                              ),
                              child: Icon(Icons.upload_rounded, size: 20, color: fg),
                            ),
                            const SizedBox(height: 12),
                            RichText(
                              textAlign: TextAlign.center,
                              text: TextSpan(
                                style: GoogleFonts.inter(fontSize: 13, color: muted),
                                children: [
                                  TextSpan(
                                    text: 'Click to upload',
                                    style: GoogleFonts.inter(
                                      fontSize: 13,
                                      color: fg,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const TextSpan(text: ' or drag and drop'),
                                ],
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'PNG, JPG or GIF (max. 2MB)',
                              style: GoogleFonts.inter(fontSize: 12, color: muted),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Upload progress bar
                    if (_isUploading) ...[
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: _uploadProgress,
                          color: primary,
                          backgroundColor: border,
                          minHeight: 6,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${(_uploadProgress * 100).toInt()}% uploaded...',
                        style: GoogleFonts.inter(fontSize: 12, color: muted),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Actions
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _isUploading ? null : () => setState(() => _imagePath = null),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.destructiveLight,
                        side: BorderSide(color: border),
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                      ),
                      child: Text('Remove', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: (_imagePath != null && !_isUploading)
                          ? () => Navigator.pop(context)
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primary,
                        foregroundColor: primaryFg,
                        disabledBackgroundColor: isDark ? AppColors.secondaryDark : AppColors.borderLight,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                      ),
                      child: Text('Save changes', style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Demo avatar widget (colored initials placeholder)
class _DemoAvatar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.chartIndigo,
      child: Center(
        child: Text(
          'JD',
          style: GoogleFonts.inter(
            fontSize: 32,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
