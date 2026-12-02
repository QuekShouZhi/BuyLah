import 'package:material_ui/material_ui.dart';

import '../themes/app_theme.dart';

/// Text field with a mic (voice) button and a send button.
class ChatInputBar extends StatefulWidget {
  final String hintText;
  final bool isListening;
  final bool isBusy;
  final ValueChanged<String> onSend;
  final VoidCallback onMicPressed;

  const ChatInputBar({
    super.key,
    required this.hintText,
    required this.isListening,
    required this.isBusy,
    required this.onSend,
    required this.onMicPressed,
  });

  @override
  State<ChatInputBar> createState() => _ChatInputBarState();
}

class _ChatInputBarState extends State<ChatInputBar> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty || widget.isBusy) return;
    widget.onSend(text);
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _controller,
            onSubmitted: (_) => _send(),
            decoration: InputDecoration(
              hintText: widget.isListening ? 'Listening…' : widget.hintText,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide: const BorderSide(color: Color(0xFFE2E8F0)),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton.filled(
          tooltip: 'Voice input',
          onPressed: widget.isBusy ? null : widget.onMicPressed,
          style: IconButton.styleFrom(
            backgroundColor: widget.isListening ? AppTheme.amber500 : const Color(0xFFF1F5F9),
            foregroundColor: widget.isListening ? Colors.white : AppTheme.textPrimary,
          ),
          icon: Icon(widget.isListening ? Icons.mic_rounded : Icons.mic_none_rounded),
        ),
        const SizedBox(width: 4),
        IconButton.filled(
          tooltip: 'Send',
          onPressed: widget.isBusy ? null : _send,
          style: IconButton.styleFrom(backgroundColor: AppTheme.emerald600),
          icon: const Icon(Icons.send_rounded, color: Colors.white),
        ),
      ],
    );
  }
}
