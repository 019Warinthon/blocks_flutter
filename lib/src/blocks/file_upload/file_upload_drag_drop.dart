import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// FileUpload-04: Image Upload with Preview
///
/// Upload zone that shows a live image preview grid after selection.
/// Web source: blocks.so/file-upload-04
class FileUploadDragDrop extends StatefulWidget {
  const FileUploadDragDrop({super.key, this.maxImages = 6, this.onImagesSelected});

  final int maxImages;
  final void Function(int count)? onImagesSelected;

  @override
  State<FileUploadDragDrop> createState() => _FileUpload04State();
}

class _FileUpload04State extends State<FileUploadDragDrop> {
  final List<_MockImage> _images = [];

  static const _mockImages = [
    _MockImage(label: 'Photo 1', color: AppColors.chartIndigo),
    _MockImage(label: 'Photo 2', color: AppColors.chartCyan),
    _MockImage(label: 'Photo 3', color: AppColors.chartAmber),
    _MockImage(label: 'Photo 4', color: AppColors.chartGreen),
    _MockImage(label: 'Photo 5', color: AppColors.chartPurple),
    _MockImage(label: 'Photo 6', color: AppColors.chartRed),
  ];

  void _addImages() {
    final remaining = widget.maxImages - _images.length;
    final toAdd = _mockImages.skip(_images.length).take(remaining.clamp(0, 2)).toList();
    if (toAdd.isEmpty) return;
    setState(() => _images.addAll(toAdd));
    widget.onImagesSelected?.call(_images.length);
  }

  void _remove(int i) => setState(() => _images.removeAt(i));

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final primary = isDark ? AppColors.primaryDark : AppColors.primaryLight;
    final primaryFg = isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;
    final secondary = isDark ? AppColors.secondaryDark : AppColors.secondaryLight;
    final canAdd = _images.length < widget.maxImages;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardBg, borderRadius: BorderRadius.circular(AppColors.radiusXl), border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Upload images', style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600, color: fg)),
              Text('${_images.length} / ${widget.maxImages} images selected', style: GoogleFonts.inter(fontSize: 13, color: muted)),
            ])),
            if (_images.isNotEmpty)
              ElevatedButton(
                onPressed: canAdd ? _addImages : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary, foregroundColor: primaryFg, elevation: 0,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppColors.radiusMd)),
                ),
                child: Text('Add more', style: GoogleFonts.inter(fontSize: 13, fontWeight: FontWeight.w500)),
              ),
          ]),
          const SizedBox(height: 16),

          if (_images.isEmpty)
            GestureDetector(
              onTap: _addImages,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 36),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppColors.radiusMd),
                  border: Border.all(color: border, style: BorderStyle.solid),
                ),
                child: Column(children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(color: secondary, borderRadius: BorderRadius.circular(12)),
                    child: Icon(Icons.add_photo_alternate_outlined, size: 24, color: muted),
                  ),
                  const SizedBox(height: 10),
                  Text('Click to add images', style: GoogleFonts.inter(fontSize: 14, color: muted)),
                  const SizedBox(height: 4),
                  Text('PNG, JPG, WEBP up to 5MB each', style: GoogleFonts.inter(fontSize: 12, color: muted)),
                ]),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, crossAxisSpacing: 8, mainAxisSpacing: 8,
              ),
              itemCount: _images.length + (canAdd ? 1 : 0),
              itemBuilder: (_, i) {
                if (i == _images.length) {
                  // Add more cell
                  return GestureDetector(
                    onTap: _addImages,
                    child: Container(
                      decoration: BoxDecoration(
                        color: secondary, borderRadius: BorderRadius.circular(AppColors.radiusMd),
                        border: Border.all(color: border),
                      ),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.add_rounded, size: 24, color: muted),
                        const SizedBox(height: 4),
                        Text('Add', style: GoogleFonts.inter(fontSize: 11, color: muted)),
                      ]),
                    ),
                  );
                }
                final img = _images[i];
                return Stack(children: [
                  Container(
                    decoration: BoxDecoration(
                      color: img.color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(AppColors.radiusMd),
                    ),
                    child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.image_rounded, size: 28, color: img.color),
                      const SizedBox(height: 4),
                      Text(img.label, style: GoogleFonts.inter(fontSize: 10, color: img.color, fontWeight: FontWeight.w500)),
                    ])),
                  ),
                  Positioned(
                    top: 4, right: 4,
                    child: GestureDetector(
                      onTap: () => _remove(i),
                      child: Container(
                        width: 20, height: 20,
                        decoration: const BoxDecoration(color: Colors.black54, shape: BoxShape.circle),
                        child: const Icon(Icons.close_rounded, size: 12, color: Colors.white),
                      ),
                    ),
                  ),
                ]);
              },
            ),
        ],
      ),
    );
  }
}

class _MockImage {
  const _MockImage({required this.label, required this.color});
  final String label;
  final Color color;
}
