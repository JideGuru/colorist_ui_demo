import 'dart:convert';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';
import '../providers/providers.dart';
import 'gemini_tools.dart';

class GeminiChatService {
  GeminiChatService(this.ref);

  final Ref ref;

  ChatStateNotifier get _chat => ref.read(chatStateProvider.notifier);

  LogStateNotifier get _log => ref.read(logStateProvider.notifier);

  ConversationStateNotifier get _conversation =>
      ref.read(conversationStateProvider.notifier);

  Future<void> notifyColorSelection(ColorData color) => sendMessage(
    'User selected color from history: ${json.encode(color.toLLMContextMap())}',
  );

  Future<void> sendMessage(String message) async {
    if (ref.read(conversationStateProvider) == ConversationState.busy) {
      _log.logWarning(
        "Can't send a message while a conversation is in progress",
      );
      return;
    }

    _conversation.busy();
    _chat.addUserMessage(message);
    _log.logUserText(message);
    final llmMessage = _chat.createLlmMessage();

    try {
      final session = await ref.read(chatSessionProvider.future);
      await _streamResponse(
        session.sendMessageStream(Content.text(message)),
        session,
        llmMessage.id,
      );
    } catch (e, st) {
      _log.logError(e, st: st);
      _chat.appendToMessage(
        llmMessage.id,
        "\nI'm sorry, I encountered an error processing your request. "
        'Please try again.',
      );
    } finally {
      _chat.finalizeMessage(llmMessage.id);
      _conversation.idle();
    }
  }

  Future<void> _streamResponse(
    Stream<GenerateContentResponse> stream,
    ChatSession session,
    String messageId,
  ) async {
    await for (final block in stream) {
      final text = block.text;
      if (text != null) {
        _log.logLlmText(text);
        _chat.appendToMessage(messageId, text);
      }

      if (block.functionCalls.isNotEmpty) {
        final tools = ref.read(geminiToolsProvider);
        final responses = Content.functionResponses([
          for (final call in block.functionCalls)
            FunctionResponse(
              call.name,
              tools.handleFunctionCall(call.name, call.args),
            ),
        ]);
        await _streamResponse(
          session.sendMessageStream(responses),
          session,
          messageId,
        );
      }
    }
  }
}

final geminiChatServiceProvider = Provider<GeminiChatService>(
  GeminiChatService.new,
);
