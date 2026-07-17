import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// AI Chat - 04: AI Chat with File Attachments
///
/// A comprehensive chat builder composer that simulates file attachment chips,
/// hover drag-over overlay states, configuration dropdown switch options,
/// and prompt trigger pills.
///
/// Web source: blocks.so/ai-04
class AiChatFileAttach extends StatefulWidget {
  const AiChatFileAttach({super.key, this.onSubmit});

  final ValueChanged<String>? onSubmit;

  @override
  State<AiChatFileAttach> createState() => _Ai04State();
}

class _AttachedFile {
  final String id;
  final String name;
  final bool isImage;

  const _AttachedFile({
    required this.id,
    required this.name,
    required this.isImage,
  });
}

class _Ai04State extends State<AiChatFileAttach> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  final List<_AttachedFile> _attachedFiles = [];
  bool _isDragOver = false;

  // Settings
  bool _autoComplete = true;
  bool _streaming = false;
  bool _showHistory = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _addMockFile() {
    final isImg = _attachedFiles.length % 2 == 0;
    final name = isImg ? 'screenshot_${_attachedFiles.length + 1}.png' : 'config_${_attachedFiles.length + 1}.json';
    setState(() {
      _attachedFiles.add(
        _AttachedFile(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: name,
          isImage: isImg,
        ),
      );
    });
  }

  void _removeFile(String id) {
    setState(() {
      _attachedFiles.removeWhere((file) => file.id == id);
    });
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSubmit?.call(text);
      _controller.clear();
      setState(() {
        _attachedFiles.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // ── Headers ──────────────────────────────────────
            Text(
              'Prompt. Refine. Ship.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 32,
                fontWeight: FontWeight.w700,
                color: fg,
                letterSpacing: -1.0,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Build real, working software just by describing it',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 16,
                color: muted,
              ),
            ),
            const SizedBox(height: 24),

            // ── Main Composer Box ────────────────────────────
            MouseRegion(
              onEnter: (_) => setState(() => _isDragOver = true),
              onExit: (_) => setState(() => _isDragOver = false),
              child: Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: cardBg,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Attached files chips
                        if (_attachedFiles.isNotEmpty) ...[
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: _attachedFiles
                                .map(
                                  (file) => Chip(
                                    avatar: Icon(
                                      file.isImage ? Icons.image_outlined : Icons.insert_drive_file_outlined,
                                      size: 13,
                                      color: muted,
                                    ),
                                    label: Text(
                                      file.name,
                                      style: GoogleFonts.inter(fontSize: 11, color: fg),
                                    ),
                                    deleteIcon: Icon(Icons.close_rounded, size: 12, color: muted),
                                    onDeleted: () => _removeFile(file.id),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                      side: BorderSide(color: border),
                                    ),
                                    backgroundColor: isDark ? AppColors.mutedDark : AppColors.mutedLight,
                                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                    padding: EdgeInsets.zero,
                                    labelPadding: const EdgeInsets.only(right: 6, left: 2),
                                  ),
                                )
                                .toList(),
                          ),
                          const SizedBox(height: 8),
                        ],

                        // Main Text input
                        TextField(
                          controller: _controller,
                          focusNode: _focusNode,
                          maxLines: 6,
                          minLines: 2,
                          style: GoogleFonts.inter(fontSize: 14, color: fg),
                          decoration: InputDecoration(
                            hintText: 'Ask anything',
                            hintStyle: GoogleFonts.inter(color: muted, fontSize: 14),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Actions bar
                        Row(
                          children: [
                            // Plus Menu
                            PopupMenuButton<String>(
                              tooltip: 'Add attachments',
                              icon: Icon(Icons.add_rounded, color: muted, size: 18),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 180),
                              color: cardBg,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: border),
                              ),
                              onSelected: (value) {
                                if (value == 'attach') {
                                  _addMockFile();
                                }
                              },
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  value: 'attach',
                                  child: Row(
                                    children: [
                                      Icon(Icons.attach_file_rounded, size: 16, color: muted),
                                      const SizedBox(width: 8),
                                      Text('Attach Files', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'url',
                                  child: Row(
                                    children: [
                                      Icon(Icons.link_rounded, size: 16, color: muted),
                                      const SizedBox(width: 8),
                                      Text('Import from URL', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                    ],
                                  ),
                                ),
                                PopupMenuItem(
                                  value: 'clipboard',
                                  child: Row(
                                    children: [
                                      Icon(Icons.assignment_outlined, size: 16, color: muted),
                                      const SizedBox(width: 8),
                                      Text('Paste from Clipboard', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            // Adjustments / Settings Menu
                            PopupMenuButton<String>(
                              tooltip: 'Adjust settings',
                              icon: Icon(Icons.tune_rounded, color: muted, size: 18),
                              padding: EdgeInsets.zero,
                              constraints: const BoxConstraints(minWidth: 200),
                              color: cardBg,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                                side: BorderSide(color: border),
                              ),
                              itemBuilder: (context) => [
                                PopupMenuItem(
                                  enabled: false,
                                  child: StatefulBuilder(
                                    builder: (context, setStateItem) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.auto_awesome_outlined, size: 16, color: muted),
                                              const SizedBox(width: 8),
                                              Text('Auto-complete', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                            ],
                                          ),
                                          Switch(
                                            value: _autoComplete,
                                            onChanged: (val) {
                                              setStateItem(() {
                                                _autoComplete = val;
                                              });
                                              setState(() {});
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                                PopupMenuItem(
                                  enabled: false,
                                  child: StatefulBuilder(
                                    builder: (context, setStateItem) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.play_arrow_outlined, size: 16, color: muted),
                                              const SizedBox(width: 8),
                                              Text('Streaming', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                            ],
                                          ),
                                          Switch(
                                            value: _streaming,
                                            onChanged: (val) {
                                              setStateItem(() {
                                                _streaming = val;
                                              });
                                              setState(() {});
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                                PopupMenuItem(
                                  enabled: false,
                                  child: StatefulBuilder(
                                    builder: (context, setStateItem) {
                                      return Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              Icon(Icons.history_rounded, size: 16, color: muted),
                                              const SizedBox(width: 8),
                                              Text('Show History', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                            ],
                                          ),
                                          Switch(
                                            value: _showHistory,
                                            onChanged: (val) {
                                              setStateItem(() {
                                                _showHistory = val;
                                              });
                                              setState(() {});
                                            },
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),

                            // Send button
                            Opacity(
                              opacity: _controller.text.trim().isEmpty ? 0.5 : 1.0,
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
                                  shape: BoxShape.circle,
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    Icons.arrow_upward_rounded,
                                    color: isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight,
                                    size: 14,
                                  ),
                                  padding: EdgeInsets.zero,
                                  onPressed: _controller.text.trim().isEmpty ? null : _submit,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Simulated Drag and Drop Overlay
                  if (_isDragOver)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: (isDark ? AppColors.mutedDark : AppColors.mutedLight).withValues(alpha: 0.95),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: border, style: BorderStyle.none),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.add_circle_outline_rounded, color: fg, size: 18),
                              const SizedBox(width: 8),
                              Text(
                                'Drop files here to add as attachments',
                                style: GoogleFonts.inter(fontSize: 13, color: fg, fontWeight: FontWeight.w500),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // ── Bottom Suggestion Pills ──────────────────────
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _buildActionPill(Icons.photo_camera_outlined, 'Clone a Screenshot', fg, border, isDark),
                _buildActionPill(Icons.interests_outlined, 'Import from Figma', fg, border, isDark),
                _buildActionPill(Icons.cloud_upload_outlined, 'Upload a Project', fg, border, isDark),
                _buildActionPill(Icons.dashboard_outlined, 'Landing Page', fg, border, isDark),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionPill(IconData icon, String text, Color fg, Color border, bool isDark) {
    return InkWell(
      onTap: () {
        _controller.text = 'Help me build a $text...';
        _focusNode.requestFocus();
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isDark ? AppColors.mutedDark.withValues(alpha: 0.5) : Colors.transparent,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14, color: fg),
            const SizedBox(width: 6),
            Text(
              text,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: fg,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
