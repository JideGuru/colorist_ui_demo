import 'package:material_ui/material_ui.dart';

import '../../models/models.dart';
import '../utils/device.dart';

typedef SendMessageCallback = void Function(String message);

class ChatInput extends StatefulWidget {
  const ChatInput({
    super.key,
    required this.conversationState,
    required this.onSend,
  });

  final ConversationState conversationState;
  final SendMessageCallback onSend;

  @override
  State<ChatInput> createState() => _ChatInputState();
}

class _ChatInputState extends State<ChatInput> {
  final _textController = TextEditingController();
  final _focusNode = FocusNode();
  bool _isComposing = false;

  bool get _isBusy => widget.conversationState == ConversationState.busy;

  bool get _canSend => _isComposing && !_isBusy;

  @override
  void dispose() {
    _textController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submit(String text) {
    if (_isBusy) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please wait for the current response to complete'),
          duration: Duration(seconds: 2),
        ),
      );
      _focusNode.requestFocus();
      return;
    }

    _textController.clear();
    setState(() => _isComposing = false);
    if (text.trim().isEmpty) return;

    widget.onSend(text);
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => _focusNode.requestFocus(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.of(context);

    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colorScheme.outline.withAlpha(128)),
      ),
      child: Row(
        children: [
          Expanded(child: _textField()),
          IconButton(
            icon: const Icon(Icons.send),
            padding: EdgeInsets.all(context.responsive(phone: 12, desktop: 8)),
            color: _canSend
                ? colorScheme.primary
                : colorScheme.outline.withAlpha(128),
            onPressed: _canSend ? () => _submit(_textController.text) : null,
          ),
        ],
      ),
    );
  }

  Widget _textField() => TextField(
    controller: _textController,
    focusNode: _focusNode,
    textInputAction: TextInputAction.send,
    decoration: InputDecoration(
      hintText: _isBusy ? 'Waiting for response...' : 'Describe a color...',
      border: InputBorder.none,
      contentPadding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: context.responsive(phone: 14, desktop: 12),
      ),
    ),
    onChanged: (text) => setState(() => _isComposing = text.trim().isNotEmpty),
    onSubmitted: _submit,
  );
}
