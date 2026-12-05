import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'models/models.dart';
import 'providers/providers.dart';
import 'ui/ui.dart';

void main() {
  runApp(const ProviderScope(child: MainApp()));
}

class MainApp extends ConsumerWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MainScreen(onSend: (message) => _echo(message, ref)),
    );
  }

  void _echo(String message, WidgetRef ref) {
    final chat = ref.read(chatStateProvider.notifier);
    final log = ref.read(logStateProvider.notifier);

    chat.addUserMessage(message);
    log.logUserText(message);
    chat.addLlmMessage(message, MessageState.complete);
    log.logLlmText(message);
  }
}
