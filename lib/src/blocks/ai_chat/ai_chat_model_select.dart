import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../theme/app_colors.dart';

/// AI Chat - 02: AI Chat with Model Selection
///
/// A modern chat composer with a model selection dropdown,
/// prompt suggestion pills, and image attachment button.
///
/// Web source: blocks.so/ai-02
class AiChatModelSelect extends StatefulWidget {
  const AiChatModelSelect({super.key, this.onSubmit});

  final ValueChanged<String>? onSubmit;

  @override
  State<AiChatModelSelect> createState() => _Ai02State();
}

class _ModelItem {
  final String value;
  final String name;
  final String description;
  final bool max;

  const _ModelItem({
    required this.value,
    required this.name,
    required this.description,
    this.max = false,
  });
}

class _PromptItem {
  final IconData icon;
  final String text;
  final String prompt;

  const _PromptItem({
    required this.icon,
    required this.text,
    required this.prompt,
  });
}

class _Ai02State extends State<AiChatModelSelect> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  static const _models = [
    _ModelItem(
      value: 'gpt-5',
      name: 'GPT-5',
      description: 'Most advanced model',
      max: true,
    ),
    _ModelItem(
      value: 'gpt-4o',
      name: 'GPT-4o',
      description: 'Fast and capable',
    ),
    _ModelItem(
      value: 'gpt-4',
      name: 'GPT-4',
      description: 'Reliable and accurate',
    ),
    _ModelItem(
      value: 'claude-3.5',
      name: 'Claude 3.5 Sonnet',
      description: 'Great for coding tasks',
    ),
  ];

  static const _prompts = [
    _PromptItem(
      icon: Icons.description_outlined,
      text: 'Write documentation',
      prompt: 'Write comprehensive documentation for this codebase, including setup instructions, API references, and usage examples.',
    ),
    _PromptItem(
      icon: Icons.speed_rounded,
      text: 'Optimize performance',
      prompt: 'Analyze the codebase for performance bottlenecks and suggest optimizations to improve loading times and runtime efficiency.',
    ),
    _PromptItem(
      icon: Icons.warning_amber_rounded,
      text: 'Find and fix 3 bugs',
      prompt: 'Scan through the codebase to identify and fix 3 critical bugs, providing detailed explanations for each fix.',
    ),
  ];

  late _ModelItem _selectedModel;

  @override
  void initState() {
    super.initState();
    _selectedModel = _models.first;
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

  void _handlePromptClick(String prompt) {
    _controller.text = prompt;
    _focusNode.requestFocus();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isNotEmpty) {
      widget.onSubmit?.call(text);
      _controller.clear();
    }
  }

  Widget _buildMaxBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.ringDark.withValues(alpha: 0.3)),
        borderRadius: BorderRadius.circular(4),
      ),
      child: ShaderMask(
        shaderCallback: (bounds) => const LinearGradient(
          colors: [Color(0xFF81A1C1), Color(0xFF7D7C9B)],
        ).createShader(Offset.zero & bounds.size),
        child: Text(
          'MAX',
          style: GoogleFonts.inter(
            fontSize: 9,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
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
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 640),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Composer Input Area ──────────────────────────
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
              child: Column(
                children: [
                  // Text field
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: TextField(
                      controller: _controller,
                      focusNode: _focusNode,
                      maxLines: 6,
                      minLines: 2,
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

                  // Bottom toolbar
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: [
                        // Cloud indicator
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: isDark ? AppColors.mutedDark : AppColors.mutedLight,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.cloud_queue_rounded, color: muted, size: 16),
                        ),
                        const SizedBox(width: 8),

                        // Model Selector Dropdown
                        PopupMenuButton<_ModelItem>(
                          tooltip: 'Select model',
                          color: cardBg,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: border),
                          ),
                          onSelected: (model) {
                            setState(() {
                              _selectedModel = model;
                            });
                          },
                          itemBuilder: (context) => _models
                              .map(
                                (m) => PopupMenuItem<_ModelItem>(
                                  value: m,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            m.name,
                                            style: GoogleFonts.inter(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: fg,
                                            ),
                                          ),
                                          if (m.max) ...[
                                            const SizedBox(width: 6),
                                            _buildMaxBadge(),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        m.description,
                                        style: GoogleFonts.inter(
                                          fontSize: 11,
                                          color: muted,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4),
                            child: Row(
                              children: [
                                Text(
                                  _selectedModel.name,
                                  style: GoogleFonts.inter(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: fg,
                                  ),
                                ),
                                if (_selectedModel.max) ...[
                                  const SizedBox(width: 6),
                                  _buildMaxBadge(),
                                ],
                                const SizedBox(width: 4),
                                Icon(Icons.keyboard_arrow_down_rounded, color: muted, size: 16),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),

                        // Image button
                        IconButton(
                          tooltip: 'Attach images',
                          icon: Icon(Icons.image_search_rounded, color: muted, size: 20),
                          onPressed: () {},
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                        ),
                        const SizedBox(width: 12),

                        // Send button
                        Opacity(
                          opacity: _controller.text.trim().isEmpty ? 0.5 : 1.0,
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.primaryDark : AppColors.primaryLight,
                              shape: BoxShape.circle,
                            ),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_upward_rounded,
                                color: isDark ? AppColors.primaryForegroundDark : AppColors.primaryForegroundLight,
                                size: 16,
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
            const SizedBox(height: 16),

            // ── Suggestion Pills ─────────────────────────────
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: _prompts
                  .map(
                    (p) => InkWell(
                      onTap: () => _handlePromptClick(p.prompt),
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
                            Icon(p.icon, size: 15, color: muted),
                            const SizedBox(width: 6),
                            Text(
                              p.text,
                              style: GoogleFonts.inter(
                                fontSize: 13,
                                color: fg,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
