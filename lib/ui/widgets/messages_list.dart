import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../utils/builders.dart';

class MessagesList extends ConsumerStatefulWidget {
  const MessagesList({super.key});

  @override
  ConsumerState<MessagesList> createState() => _MessagesListState();
}

class _MessagesListState extends ConsumerState<MessagesList> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final messages = ref.watch(chatStateProvider);

    ref.listen(chatStateProvider, (_, _) {
      scrollToBottomAfterFrame(_scrollController);
    });

    if (messages.isEmpty) {
      return Center(child: placeholderText('Describe a color to get started'));
    }

    return LayoutBuilder(
      builder: (context, constraints) => ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(vertical: 16),
        itemCount: messages.length,
        itemBuilder: (context, index) =>
            _bubble(messages[index], constraints.maxWidth * 0.75),
      ),
    );
  }

  Widget _bubble(Message message, double maxWidth) {
    final colorScheme = ColorScheme.of(context);
    final isUser = message.role == MessageRole.user;

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(12),
        constraints: BoxConstraints(maxWidth: maxWidth),
        decoration: isUser
            ? tintedBox(colorScheme.primary, radius: 12)
            : BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: colorScheme.outlineVariant),
              ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 8,
          children: [
            MarkdownBody(
              data: message.content,
              selectable: true,
              styleSheet: MarkdownStyleSheet(p: const TextStyle(height: 1.4)),
            ),
            if (message.state == MessageState.streaming) _thinkingIndicator(),
          ],
        ),
      ),
    );
  }

  Widget _thinkingIndicator() => Row(
    mainAxisSize: MainAxisSize.min,
    spacing: 8,
    children: [
      const SizedBox.square(
        dimension: 12,
        child: CircularProgressIndicator(strokeWidth: 2),
      ),
      Text(
        'Thinking...',
        style: TextStyle(fontSize: 12, color: ColorScheme.of(context).outline),
      ),
    ],
  );
}
