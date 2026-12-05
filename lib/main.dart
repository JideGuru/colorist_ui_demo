import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'providers/providers.dart';
import 'services/gemini_chat_service.dart';
import 'ui/ui.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final model = ref.watch(geminiModelProvider);
    final chatService = ref.read(geminiChatServiceProvider);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: model.when(
        data: (_) => MainScreen(
          conversationState: ref.watch(conversationStateProvider),
          onColorSelected: chatService.notifyColorSelection,
          onSend: chatService.sendMessage,
        ),
        loading: () =>
            const LoadingScreen(message: 'Initializing Gemini model'),
        error: (error, _) => ErrorScreen(error: error),
      ),
    );
  }
}
