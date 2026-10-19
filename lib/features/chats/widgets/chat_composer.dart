import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

/// Floating message composer dock matching the Google Stitch reference design.
///
/// Contains an attachment button, styled rounded input capsule, quick camera
/// button, and circular send/action button.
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
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [
            Color(0xFF0E0907), // espresso-950
            Color(0xE60E0907),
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
                color: const Color(0xE6251B14), // #251B14 at 90%
                borderRadius: BorderRadius.circular(24.0),
                border: Border.all(
                  color: const Color(0x1AFFFFFF), // 10% white border
                  width: 1.0,
                ),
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
                      child: const Icon(
                        Icons.attach_file_rounded,
                        size: 20.0,
                        color: Color(0xFFB5AAA1), // warm-400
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
                            const SnackBar(
                              content: Text('Attachment menu'),
                              duration: Duration(seconds: 1),
                              backgroundColor: AppColors.surfaceContainerHigh,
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
                      style: const TextStyle(
                        fontSize: 14.0,
                        color: Color(0xFFF5EFEB), // warm-100
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Type here',
                        hintStyle: TextStyle(
                          fontSize: 14.0,
                          color: Color(0xFF7E736B), // warm-600
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 4.0,
                          vertical: 12.0,
                        ),
                        isDense: true,
                      ),
                    ),
                  ),

                  // Quick Camera Button
                  IconButton(
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                      size: 20.0,
                      color: Color(0xFFB5AAA1),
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
                            const SnackBar(
                              content: Text('Camera capture placeholder'),
                              duration: Duration(seconds: 1),
                              backgroundColor: AppColors.surfaceContainerHigh,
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
              color: _hasText
                  ? AppColors.primary
                  : const Color(0xFF342820), // Stitch FAB color
              border: Border.all(color: const Color(0x1AFFFFFF), width: 1.0),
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
                          ? const Color(0xFF140F0C)
                          : const Color(0xFFE6DDD5),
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
