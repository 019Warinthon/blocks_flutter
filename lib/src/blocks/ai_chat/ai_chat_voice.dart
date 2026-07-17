import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// AI Chat - 01: AI Chat with Voice Input
///
/// A centered modern search/chat composer with a header,
/// expandable input layout, attachment dropdown menu,
/// voice record buttons, and dynamic height state.
///
/// Web source: blocks.so/ai-01
class AiChatVoice extends StatefulWidget {
  const AiChatVoice({super.key, this.onSubmit});

  final ValueChanged<String>? onSubmit;

  @override
  State<AiChatVoice> createState() => _Ai01State();
}

class _Ai01State extends State<AiChatVoice> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _onTextChanged() {
    final text = _controller.text;
    final shouldExpand = text.length > 100 || text.contains('\n');
    if (shouldExpand != _isExpanded) {
      setState(() {
        _isExpanded = shouldExpand;
      });
    }
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSubmit?.call(text);
      _controller.clear();
      setState(() {
        _isExpanded = false;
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
            // ── Header Title ─────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Text(
                'How can I help you today?',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: fg,
                  height: 1.3,
                ),
              ),
            ),

            // ── Composer Container ───────────────────────────
            Container(
              decoration: BoxDecoration(
                color: isDark ? cardBg.withValues(alpha: 0.5) : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_isExpanded) ...[
                    // Expanded Mode: Input field takes full width
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                      child: TextField(
                        controller: _controller,
                        focusNode: _focusNode,
                        maxLines: 8,
                        minLines: 2,
                        keyboardType: TextInputType.multiline,
                        style: GoogleFonts.inter(fontSize: 15, color: fg),
                        decoration: InputDecoration(
                          hintText: 'Ask anything',
                          hintStyle: GoogleFonts.inter(color: muted, fontSize: 15),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Actions Footer
                    Row(
                      children: [
                        _buildRecordButtons(muted),
                        const Spacer(),
                        if (_controller.text.trim().isNotEmpty)
                          _buildSendButton(fg, isDark),
                      ],
                    ),
                  ] else ...[
                    // Compact Mode: Plus button, Textfield, and Record/Send buttons in one row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        _buildPlusDropdownButton(muted, cardBg, fg, border),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            focusNode: _focusNode,
                            maxLines: 1,
                            style: GoogleFonts.inter(fontSize: 15, color: fg),
                            decoration: InputDecoration(
                              hintText: 'Ask anything',
                              hintStyle: GoogleFonts.inter(color: muted, fontSize: 15),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: EdgeInsets.zero,
                            ),
                            onSubmitted: (_) => _submit(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildRecordButtons(muted),
                        if (_controller.text.trim().isNotEmpty) ...[
                          const SizedBox(width: 8),
                          _buildSendButton(fg, isDark),
                        ],
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlusDropdownButton(Color muted, Color cardBg, Color fg, Color border) {
    return PopupMenuButton<String>(
      tooltip: 'Add attachments',
      icon: Icon(Icons.add_circle_outline_rounded, color: muted, size: 24),
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints(minWidth: 200),
      color: cardBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: border),
      ),
      onSelected: (value) {
        // Implement action based on selected menu
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: 'files',
          child: Row(
            children: [
              Icon(Icons.attach_file_rounded, size: 18, color: muted),
              const SizedBox(width: 10),
              Text(
                'Add photos & files',
                style: GoogleFonts.inter(fontSize: 13, color: fg),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'agent',
          child: Row(
            children: [
              Icon(Icons.auto_awesome_outlined, size: 18, color: muted),
              const SizedBox(width: 10),
              Text(
                'Agent mode',
                style: GoogleFonts.inter(fontSize: 13, color: fg),
              ),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'research',
          child: Row(
            children: [
              Icon(Icons.search_rounded, size: 18, color: muted),
              const SizedBox(width: 10),
              Text(
                'Deep Research',
                style: GoogleFonts.inter(fontSize: 13, color: fg),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildRecordButtons(Color muted) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          tooltip: 'Record audio message',
          icon: Icon(Icons.mic_none_rounded, color: muted, size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {},
        ),
        const SizedBox(width: 8),
        IconButton(
          tooltip: 'Audio visualization',
          icon: Icon(Icons.waves_rounded, color: muted, size: 20),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildSendButton(Color fg, bool isDark) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        tooltip: 'Send message',
        icon: Icon(
          Icons.arrow_upward_rounded,
          color: isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight,
          size: 16,
        ),
        padding: EdgeInsets.zero,
        onPressed: _submit,
      ),
    );
  }
}
