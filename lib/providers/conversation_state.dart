import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';

class ConversationStateNotifier extends Notifier<ConversationState> {
  @override
  ConversationState build() => ConversationState.idle;

  void busy() => state = ConversationState.busy;

  void idle() => state = ConversationState.idle;
}

final conversationStateProvider =
    NotifierProvider<ConversationStateNotifier, ConversationState>(
      ConversationStateNotifier.new,
    );
