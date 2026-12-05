import 'package:firebase_ai/firebase_ai.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../firebase_options.dart';
import '../services/gemini_tools.dart';

const _geminiModel = 'gemini-2.5-flash';

final firebaseAppProvider = FutureProvider<FirebaseApp>(
  (ref) =>
      Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform),
  retry: (_, _) => null,
);

final systemPromptProvider = FutureProvider<String>(
  (ref) => rootBundle.loadString('assets/system_prompt.md'),
);

final geminiModelProvider = FutureProvider<GenerativeModel>((ref) async {
  await ref.watch(firebaseAppProvider.future);
  final systemPrompt = await ref.watch(systemPromptProvider.future);

  return FirebaseAI.googleAI().generativeModel(
    model: _geminiModel,
    systemInstruction: Content.system(systemPrompt),
    tools: ref.watch(geminiToolsProvider).tools,
  );
}, retry: (_, _) => null);

final chatSessionProvider = FutureProvider<ChatSession>((ref) async {
  final model = await ref.watch(geminiModelProvider.future);
  return model.startChat();
});
