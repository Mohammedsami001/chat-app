import 'package:flutter/material.dart';

import '../../../core/theme/app_theme_colors.dart';

/// Floating message composer dock matching the Google Stitch reference design.
///
/// Contains an attachment button, styled rounded input capsule, quick camera
/// button, and circular send/action button dynamically responding to the active theme.
class ChatComposer extends StatefulWidget {
  const ChatComposer({
    super.key,
    required this.onSend,
    this.onAttachmentTap,
    this.onCameraTap,
  });

  /// Called when the user sends a non-empty message.
  final ValueChanged<String> onSend;

  /// Optional attachment callback.
  final VoidCallback? onAttachmentTap;

  /// Optional camera callback.
  final VoidCallback? onCameraTap;

  @override
  State<ChatComposer> createState() => _ChatComposerState();
}

class _ChatComposerState extends State<ChatComposer> {
  final TextEditingController _controller = TextEditingController();
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleTextChange);
  }

  void _handleTextChange() {
    final hasText = _controller.text.trim().isNotEmpty;
    if (_hasText != hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    widget.onSend(text);
    _controller.clear();
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeColors = AppThemeColors.of(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            themeColors.backgroundDark,
            themeColors.backgroundDark.withValues(alpha: 0.9),
            Colors.transparent,
          ],
        ),
      ),
      padding: EdgeInsets.fromLTRB(
        14.0,
        8.0,
        14.0,
        MediaQuery.of(context).padding.bottom + 12.0,
      ),
      child: Row(
        children: [
          // Input Capsule
          Expanded(
            child: Container(
              height: 46.0,
              decoration: BoxDecoration(
                color: themeColors.surfaceInput,
                borderRadius: BorderRadius.circular(24.0),
                border: Border.all(color: themeColors.borderSubtle, width: 1.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.35),
                    blurRadius: 10.0,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                children: [
                  // Attachment Paperclip Button
                  IconButton(
                    icon: Transform.rotate(
                      angle: 0.785398, // 45 degrees
                      child: Icon(
                        Icons.attach_file_rounded,
                        size: 20.0,
                        color: themeColors.textSand,
                      ),
                    ),
                    tooltip: 'Add attachment',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 32.0,
                      minHeight: 32.0,
                    ),
                    onPressed:
                        widget.onAttachmentTap ??
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Attachment menu'),
                              duration: const Duration(seconds: 1),
                              backgroundColor: themeColors.surfaceContainerHigh,
                            ),
                          );
                        },
                  ),

                  // Text Field
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _submit(),
                      style: TextStyle(
                        fontSize: 14.0,
                        color: themeColors.textPrimary,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Type here',
                        hintStyle: TextStyle(
                          fontSize: 14.0,
                          color: themeColors.textDisabled,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 4.0,
                          vertical: 12.0,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),

                  // Quick Camera Button
                  IconButton(
                    icon: Icon(
                      Icons.camera_alt_outlined,
                      size: 20.0,
                      color: themeColors.textSand,
                    ),
                    tooltip: 'Open camera',
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(
                      minWidth: 32.0,
                      minHeight: 32.0,
                    ),
                    onPressed:
                        widget.onCameraTap ??
                        () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text('Camera capture placeholder'),
                              duration: const Duration(seconds: 1),
                              backgroundColor: themeColors.surfaceContainerHigh,
                            ),
                          );
                        },
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10.0),

          // Send / Action Circular Button
          Container(
            width: 44.0,
            height: 44.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _hasText ? themeColors.primary : themeColors.fabBackground,
              border: Border.all(
                color: themeColors.borderGlassDock,
                width: 1.0,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 10.0,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              shape: const CircleBorder(),
              child: Tooltip(
                message: _hasText ? 'Send message' : 'Action',
                child: InkWell(
                  key: const ValueKey('chat_composer_action_button'),
                  onTap: _hasText ? _submit : widget.onAttachmentTap,
                  customBorder: const CircleBorder(),
                  child: Center(
                    child: Icon(
                      _hasText ? Icons.send_rounded : Icons.add_rounded,
                      size: 22.0,
                      color: _hasText
                          ? themeColors.background
                          : themeColors.fabForeground,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
