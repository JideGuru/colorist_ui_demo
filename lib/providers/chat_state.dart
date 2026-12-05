import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';

class ChatStateNotifier extends Notifier<List<Message>> {
  @override
  List<Message> build() => const [];

  Message addUserMessage(String content) => _add(
    Message(
      content: content,
      role: MessageRole.user,
      state: MessageState.complete,
    ),
  );

  Message addLlmMessage(String content, MessageState messageState) => _add(
    Message(content: content, role: MessageRole.llm, state: messageState),
  );

  Message createLlmMessage() => addLlmMessage('', MessageState.streaming);

  void appendToMessage(String id, String text) => _update(
    id,
    (message) => message.copyWith(content: message.content + text),
  );

  void finalizeMessage(String id) => _update(
    id,
    (message) => message.copyWith(
      content: message.content.trimRight(),
      state: MessageState.complete,
    ),
  );

  Message _add(Message message) {
    state = [...state, message];
    return message;
  }

  void _update(String id, Message Function(Message) transform) {
    state = [
      for (final message in state)
        message.id == id ? transform(message) : message,
    ];
  }
}

final chatStateProvider = NotifierProvider<ChatStateNotifier, List<Message>>(
  ChatStateNotifier.new,
);
