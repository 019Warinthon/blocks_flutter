import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// FileUpload-03: Multi-file Upload List
///
/// Upload multiple files with individual progress bars and remove buttons.
/// Web source: blocks.so/file-upload-03
class FileUploadMultiDropzone extends StatefulWidget {
  const FileUploadMultiDropzone({super.key, this.onUploadAll});

  final VoidCallback? onUploadAll;

  @override
  State<FileUploadMultiDropzone> createState() => _FileUpload03State();
}

class _FileUpload03State extends State<FileUploadMultiDropzone> {
  final List<_FileItem> _files = [
    _FileItem(name: 'brand_guidelines.pdf', size: '2.4 MB', type: 'pdf'),
    _FileItem(name: 'hero_image.png', size: '1.1 MB', type: 'image'),
    _FileItem(name: 'product_video.mp4', size: '18.7 MB', type: 'video'),
    _FileItem(name: 'data_export.csv', size: '340 KB', type: 'csv'),
  ];

  Future<void> _uploadAll() async {
    for (final f in _files) {
      setState(() { f.uploading = true; f.progress = 0; });
      for (int i = 1; i <= 10; i++) {
        await Future.delayed(const Duration(milliseconds: 120));
        if (!mounted) return;
        setState(() => f.progress = i / 10);
      }
      setState(() { f.uploading = false; f.done = true; });
    }
    widget.onUploadAll?.call();
  }

  void _remove(int i) => setState(() => _files.removeAt(i));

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

    final allDone = _files.every((f) => f.done);
    final anyUploading = _files.any((f) => f.uploading);

    return Container(
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppColors.radiusXl),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(children: [
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Upload files', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
                Text('${_files.length} files selected', style: GoogleFonts.inter(fontSize: 13, color: muted)),
              ])),
              if (!allDone && !anyUploading)
                ElevatedButton(
                  onPressed: _uploadAll,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                  ),
                  child: Text('Upload all', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
                )
              else if (allDone)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(color: AppColors.successBackground, borderRadius: BorderRadius.circular(AppColors.radiusFull)),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    const Icon(Icons.check_rounded, size: 13, color: AppColors.success),
                    const SizedBox(width: 4),
                    Text('All done!', style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.successForeground)),
                  ]),
                ),
            ]),
          ),
          Divider(color: border, height: 1),

          ..._files.asMap().entries.map((entry) {
            final i = entry.key;
            final f = entry.value;
            final (color, icon) = _typeStyle(f.type);
            return Column(children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Column(children: [
                  Row(children: [
                    Container(
                      width: 36, height: 36,
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(icon, size: 18, color: color),
                    ),
                    const SizedBox(width: 12),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(f.name, style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500, color: fg), overflow: TextOverflow.ellipsis),
                      Text(f.size, style: GoogleFonts.inter(fontSize: 12, color: muted)),
                    ])),
                    if (f.done)
                      const Icon(Icons.check_circle_rounded, size: 20, color: AppColors.success)
                    else if (!f.uploading)
                      IconButton(
                        icon: Icon(Icons.close_rounded, size: 16, color: muted),
                        onPressed: () => _remove(i),
                        constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                        padding: EdgeInsets.zero,
                      ),
                  ]),
                  if (f.uploading || f.done) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(AppColors.radiusFull),
                      child: LinearProgressIndicator(
                        value: f.progress, minHeight: 4,
                        backgroundColor: trackColor,
                        valueColor: AlwaysStoppedAnimation(f.done ? AppColors.success : primary),
                      ),
                    ),
                  ],
                ]),
              ),
              if (i < _files.length - 1) Divider(color: border, height: 1),
            ]);
          }),
        ],
      ),
    );
  }

  (Color, IconData) _typeStyle(String type) => switch (type) {
    'pdf' => (AppColors.chartRed, Icons.picture_as_pdf_rounded),
    'image' => (AppColors.chartCyan, Icons.image_rounded),
    'video' => (AppColors.chartPurple, Icons.videocam_rounded),
    'csv' => (AppColors.chartGreen, Icons.table_chart_rounded),
    _ => (AppColors.chartNeutral, Icons.insert_drive_file_rounded),
  };
}

class _FileItem {
  _FileItem({required this.name, required this.size, required this.type});
  final String name, size, type;
  bool uploading = false;
  bool done = false;
  double progress = 0;
}
