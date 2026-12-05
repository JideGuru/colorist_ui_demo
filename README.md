# Colorist

A Flutter app where you describe a color in plain language and Gemini sets it,
based on the [Build a Gemini powered Flutter app](https://codelabs.developers.google.com/codelabs/flutter-gemini-colorist) codelab.
The UI comes from the [`colorist_ui`](https://pub.dev/packages/colorist_ui) package.

## Branches

| Branch | Codelab code | Contents |
| --- | --- | --- |
| `workshop/start` | `step_01` | Starter app. The "LLM" just echoes your message back. |
| `workshop/complete` | `step_07` | Finished app: Firebase AI Logic, Gemini chat, system prompt, `set_color` tool, streaming and history sync. |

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

After adding or changing `@riverpod` providers, regenerate code:

```bash
dart run build_runner build --delete-conflicting-outputs
```

## Workshop steps

1. Connect Firebase: run `flutterfire configure`, add `firebase_core` and `firebase_ai`, create Gemini providers and `GeminiChatService`.
2. Add a system prompt in `assets/system_prompt.md`.
3. Declare the `set_color` function in `lib/services/gemini_tools.dart`.
4. Handle function calls and update the color.
5. Stream responses and track conversation state.
6. Tell Gemini when the user picks a color from history.
