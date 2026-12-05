# Colorist

A Flutter app where you describe a color in plain language and Gemini sets it,
based on the [Build a Gemini powered Flutter app](https://codelabs.developers.google.com/codelabs/flutter-gemini-colorist) codelab.

## Branches

| Branch | Contents |
| --- | --- |
| `workshop/start` | Full UI and app state. The "LLM" just echoes your message back. |
| `workshop/complete` | Finished app: Firebase AI Logic, Gemini chat, system prompt and the `set_color` tool. |

## Getting started

Connect your own Firebase project (with Firebase AI Logic enabled) first:

```bash
flutterfire configure
```

Then run the app:

```bash
flutter pub get
flutter run
```

## Workshop steps

1. Run the starter and explore `lib/ui`, `lib/providers` and `lib/models`.
2. Create a Firebase project, enable Firebase AI Logic, then run `flutterfire configure`.
3. Add `firebase_core` and `firebase_ai`, and create Gemini providers in `lib/providers/gemini.dart`.
4. Build `GeminiChatService` in `lib/services/gemini_chat_service.dart` and wire it into `main.dart`.
5. Add a system prompt in `assets/system_prompt.md`.
6. Declare and handle the `set_color` function in `lib/services/gemini_tools.dart`.
7. Stream responses and track conversation state so the UI shows progress.
8. Tell Gemini when the user picks a color from history.
