import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// AI Chat - 03: AI Chat Compact Interface
///
/// A compact chat input composer featuring an add dropdown,
/// an auto-mode selector, and various model, agent,
/// and performance settings at the bottom.
///
/// Web source: blocks.so/ai-03
class AiChatCompact extends StatefulWidget {
  const AiChatCompact({super.key, this.onSubmit});

  final ValueChanged<String>? onSubmit;

  @override
  State<AiChatCompact> createState() => _Ai03State();
}

class _Ai03State extends State<AiChatCompact> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  String _selectedModel = 'Local';
  String _selectedAgent = 'Agent';
  String _selectedPerformance = 'High';
  bool _autoMode = false;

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

  void _submit() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSubmit?.call(text);
      _controller.clear();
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
        constraints: const BoxConstraints(maxWidth: 576),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Main Composer Container ──────────────────────
            Container(
              decoration: BoxDecoration(
                color: cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Text Area
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      maxLines: 5,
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
                  ),

                  // Bottom toolbar row
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Row(
                      children: [
                        // Plus Dropdown Button
                        PopupMenuButton<String>(
                          tooltip: 'Add attachments',
                          icon: Icon(Icons.add_circle_outline_rounded, color: muted, size: 20),
                          constraints: const BoxConstraints(minWidth: 160),
                          color: cardBg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: border),
                          ),
                          onSelected: (value) {},
                          itemBuilder: (context) => [
                            PopupMenuItem(
                              value: 'files',
                              child: Row(
                                children: [
                                  Icon(Icons.attach_file_rounded, size: 16, color: muted),
                                  const SizedBox(width: 8),
                                  Text('Attach Files', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'code',
                              child: Row(
                                children: [
                                  Icon(Icons.code_rounded, size: 16, color: muted),
                                  const SizedBox(width: 8),
                                  Text('Code Interpreter', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'web',
                              child: Row(
                                children: [
                                  Icon(Icons.language_rounded, size: 16, color: muted),
                                  const SizedBox(width: 8),
                                  Text('Web Search', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                ],
                              ),
                            ),
                            PopupMenuItem(
                              value: 'history',
                              child: Row(
                                children: [
                                  Icon(Icons.history_rounded, size: 16, color: muted),
                                  const SizedBox(width: 8),
                                  Text('Chat History', style: GoogleFonts.inter(fontSize: 12, color: fg)),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Auto button
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _autoMode = !_autoMode;
                            });
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: _autoMode
                                    ? (isDark ? AppColors.primaryDark : AppColors.primaryLight).withValues(alpha: 0.3)
                                    : border,
                              ),
                              color: _autoMode
                                  ? (isDark ? AppColors.primaryDark : AppColors.primaryLight).withValues(alpha: 0.1)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.auto_fix_high_rounded,
                                  size: 13,
                                  color: _autoMode
                                      ? (isDark ? AppColors.primaryDark : AppColors.primaryLight)
                                      : muted,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Auto',
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: _autoMode
                                        ? (isDark ? AppColors.primaryDark : AppColors.primaryLight)
                                        : fg,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
                                Icons.send_rounded,
                                color: isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight,
                                size: 13,
                              ),
                              padding: EdgeInsets.zero,
                              onPressed: _controller.text.trim().isEmpty ? null : _submit,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // ── Settings Dropdowns row ──────────────────────
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                // Model selection Dropdown
                _buildBottomSelector(
                  icon: Icons.computer_rounded,
                  label: _selectedModel,
                  options: ['Local', 'Cloud'],
                  onSelected: (val) => setState(() => _selectedModel = val),
                  fg: fg,
                  muted: muted,
                  border: border,
                  cardBg: cardBg,
                ),

                // Agent selection Dropdown
                _buildBottomSelector(
                  icon: Icons.person_outline_rounded,
                  label: _selectedAgent,
                  options: ['Agent', 'Assistant'],
                  onSelected: (val) => setState(() => _selectedAgent = val),
                  fg: fg,
                  muted: muted,
                  border: border,
                  cardBg: cardBg,
                ),

                // Performance selection Dropdown
                _buildBottomSelector(
                  icon: Icons.flash_on_rounded,
                  label: _selectedPerformance,
                  options: ['High', 'Medium', 'Low'],
                  onSelected: (val) => setState(() => _selectedPerformance = val),
                  fg: fg,
                  muted: muted,
                  border: border,
                  cardBg: cardBg,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomSelector({
    required IconData icon,
    required String label,
    required List<String> options,
    required ValueChanged<String> onSelected,
    required Color fg,
    required Color muted,
    required Color border,
    required Color cardBg,
  }) {
    return PopupMenuButton<String>(
      tooltip: 'Set option',
      color: cardBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: border),
      ),
      onSelected: onSelected,
      itemBuilder: (context) => options
          .map(
            (o) => PopupMenuItem(
              value: o,
              child: Text(o, style: GoogleFonts.inter(fontSize: 12, color: fg)),
            ),
          )
          .toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.transparent),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 13, color: muted),
            const SizedBox(width: 4),
            Text(
              label,
              style: GoogleFonts.inter(fontSize: 12, color: fg, fontWeight: FontWeight.w500),
            ),
            const SizedBox(width: 2),
            Icon(Icons.keyboard_arrow_down_rounded, size: 13, color: muted),
          ],
        ),
      ),
    );
  }
}
