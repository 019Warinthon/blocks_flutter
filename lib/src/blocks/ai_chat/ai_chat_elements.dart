import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// AI Chat - 05: AI Elements Chat
///
/// A fully functional interactive mock chat workspace featuring a scrollable
/// message board, styling indicators, a composer footer with tools, and a
/// simulated async response workflow.
///
/// Web source: blocks.so/ai-05
class AiChatElements extends StatefulWidget {
  const AiChatElements({super.key});

  @override
  State<AiChatElements> createState() => _Ai05State();
}

class _DemoMessage {
  final String id;
  final String role; // 'user' or 'assistant'
  final String content;

  const _DemoMessage({
    required this.id,
    required this.role,
    required this.content,
  });
}

class _Ai05State extends State<AiChatElements> {
  final List<_DemoMessage> _messages = [];
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  bool _isReady = true;
  Timer? _replyTimer;

  static const _responses = [
    'Here is a quick outline you can reuse:\n\n1. Swap the mock response with a real API call.\n2. Stream tokens into `MessageResponse`.\n3. Keep the layout exactly as-is for a consistent UI.',
    'If you want multi-model support, add a small model selector next to the status badge and pass the selection to your backend.',
    'You can also inject tools like file upload or voice input by adding buttons to the prompt footer.',
  ];

  int _responseIndex = 0;

  @override
  void initState() {
    super.initState();
    _messages.addAll([
      const _DemoMessage(
        id: 'intro',
        role: 'assistant',
        content: '**Welcome back.** I can help you explore this chat block.\n\n- Draft UI copy\n- Summarize docs\n- Turn notes into tasks\n\nAsk me anything and I will respond with a demo reply.',
      ),
      const _DemoMessage(
        id: 'question',
        role: 'user',
        content: 'What makes this chat block reusable?',
      ),
      const _DemoMessage(
        id: 'answer',
        role: 'assistant',
        content: 'It is built with **AI Elements** for conversation layout and input, plus shadcn/ui for the chrome. That means you can drop it into other screens and wire it up to a real AI backend later.',
      ),
    ]);
    _controller.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSend() {
    final text = _controller.text.trim();
    if (text.isEmpty || !_isReady) return;

    setState(() {
      _messages.add(
        _DemoMessage(
          id: 'user-${DateTime.now().millisecondsSinceEpoch}',
          role: 'user',
          content: text,
        ),
      );
      _controller.clear();
      _isReady = false;
    });
    _scrollToBottom();

    // Simulate async reply
    _replyTimer = Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          _DemoMessage(
            id: 'assistant-${DateTime.now().millisecondsSinceEpoch}',
            role: 'assistant',
            content: _responses[_responseIndex % _responses.length],
          ),
        );
        _responseIndex++;
        _isReady = true;
      });
      _scrollToBottom();
    });
  }

  void _resetChat() {
    _replyTimer?.cancel();
    setState(() {
      _messages.clear();
      _messages.add(
        const _DemoMessage(
          id: 'intro',
          role: 'assistant',
          content: '**Welcome back.** I can help you explore this chat block.\n\n- Draft UI copy\n- Summarize docs\n- Turn notes into tasks\n\nAsk me anything and I will respond with a demo reply.',
        ),
      );
      _isReady = true;
      _responseIndex = 0;
    });
    _scrollToBottom();
  }

  /// A basic custom renderer that formats simple Markdown like bold `**text**`
  /// and lines that start with `-` as bullet lists.
  Widget _buildFormattedText(String text, Color fg, Color muted) {
    final lines = text.split('\n');
    final children = <Widget>[];

    for (var i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.isEmpty) {
        children.add(const SizedBox(height: 8));
        continue;
      }

      // Check if it's a bullet item
      if (line.startsWith('-')) {
        children.add(
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: GoogleFonts.inter(fontSize: 14, color: fg, fontWeight: FontWeight.bold)),
                Expanded(
                  child: _renderInlineSpanText(line.substring(1).trim(), fg),
                ),
              ],
            ),
          ),
        );
      }
      // Check if it's a numbered list item
      else if (RegExp(r'^\d+\.').hasMatch(line)) {
        final dotIndex = line.indexOf('.');
        final numPart = line.substring(0, dotIndex + 1);
        final textPart = line.substring(dotIndex + 1).trim();
        children.add(
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$numPart ', style: GoogleFonts.inter(fontSize: 14, color: fg, fontWeight: FontWeight.w600)),
                Expanded(
                  child: _renderInlineSpanText(textPart, fg),
                ),
              ],
            ),
          ),
        );
      } else {
        // Plain text with bold support
        children.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: _renderInlineSpanText(line, fg),
          ),
        );
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: children,
    );
  }

  Widget _renderInlineSpanText(String line, Color fg) {
    final parts = line.split('**');
    final spans = <TextSpan>[];

    for (var i = 0; i < parts.length; i++) {
      final isBold = i % 2 == 1;
      spans.add(
        TextSpan(
          text: parts[i],
          style: GoogleFonts.inter(
            fontSize: 14,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: fg,
            height: 1.5,
          ),
        ),
      );
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final fg = isDark ? AppColors.foregroundDark : AppColors.foregroundLight;
    final muted = isDark ? AppColors.mutedForegroundDark : AppColors.mutedForegroundLight;
    final border = isDark ? AppColors.borderDark : AppColors.borderLight;
    final cardBg = isDark ? AppColors.cardDark : AppColors.cardLight;

    return Center(
      child: Container(
        height: 500,
        constraints: const BoxConstraints(maxWidth: 640),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.05),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            // ── Header ───────────────────────────────────────
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: border)),
              ),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Documenso Chat',
                        style: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w600, color: fg),
                      ),
                      const SizedBox(height: 2),
                      Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: const BoxDecoration(
                              color: AppColors.success,
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            'Live preview',
                            style: GoogleFonts.inter(fontSize: 11, color: muted),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            '- Powered by shadcn/ui',
                            style: GoogleFonts.inter(fontSize: 11, color: muted),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Refresh / Reset',
                    icon: Icon(Icons.refresh_rounded, color: muted, size: 18),
                    onPressed: _resetChat,
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    tooltip: 'Settings',
                    icon: Icon(Icons.tune_rounded, color: muted, size: 18),
                    onPressed: () {},
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
            ),

            // ── Scrollable Conversation ──────────────────────
            Expanded(
              child: Container(
                color: isDark ? Colors.black.withValues(alpha: 0.15) : AppColors.mutedLight.withValues(alpha: 0.2),
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.all(16),
                  itemCount: _messages.length + (_isReady ? 0 : 1),
                  itemBuilder: (context, i) {
                    if (i == _messages.length) {
                      // Rendering Typying / Loading state
                      return Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.mutedDark : AppColors.backgroundLight,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: border),
                          ),
                          child: SizedBox(
                            width: 32,
                            height: 12,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: List.generate(
                                3,
                                (index) => Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    color: muted.withValues(alpha: 0.6),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }

                    final msg = _messages[i];
                    final isUser = msg.role == 'user';

                    return Align(
                      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        constraints: const BoxConstraints(maxWidth: 480),
                        decoration: BoxDecoration(
                          color: isUser
                              ? (isDark ? AppColors.primaryDark : AppColors.primaryLight)
                              : (isDark ? AppColors.mutedDark : AppColors.backgroundLight),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isUser ? Colors.transparent : border),
                        ),
                        child: _buildFormattedText(
                          msg.content,
                          isUser
                              ? (isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight)
                              : fg,
                          muted,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            // ── Composer Input footer ────────────────────────
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: border)),
              ),
              child: Column(
                children: [
                  TextField(
                    controller: _controller,
                    maxLines: 3,
                    minLines: 1,
                    enabled: _isReady,
                    style: GoogleFonts.inter(fontSize: 14, color: fg),
                    decoration: InputDecoration(
                      hintText: 'Ask about the block, UI patterns, or an AI workflow',
                      hintStyle: GoogleFonts.inter(color: muted, fontSize: 13),
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                    onSubmitted: (_) => _handleSend(),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      IconButton(
                        tooltip: 'Attach Files',
                        icon: Icon(Icons.attach_file_rounded, color: muted, size: 18),
                        onPressed: _isReady ? () {} : null,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        tooltip: 'Quick prompts',
                        icon: Icon(Icons.flash_on_rounded, color: muted, size: 18),
                        onPressed: _isReady ? () {} : null,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const SizedBox(width: 12),
                      IconButton(
                        tooltip: 'New Chat',
                        icon: Icon(Icons.chat_bubble_outline_rounded, color: muted, size: 18),
                        onPressed: _isReady ? _resetChat : null,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                      ),
                      const Spacer(),

                      // Send icon
                      Opacity(
                        opacity: _controller.text.trim().isEmpty || !_isReady ? 0.5 : 1.0,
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
                            onPressed: _controller.text.trim().isEmpty || !_isReady ? null : _handleSend,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
