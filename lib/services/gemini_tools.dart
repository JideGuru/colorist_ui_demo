import 'package:firebase_ai/firebase_ai.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/color_state.dart';
import '../providers/log_state.dart';

class GeminiTools {
  GeminiTools(this.ref);

  final Ref ref;

  FunctionDeclaration get _setColor => FunctionDeclaration(
    'set_color',
    'Set the color of the display square based on red, green, and blue values.',
    parameters: {
      'red': Schema.number(description: 'Red component value (0.0 - 1.0)'),
      'green': Schema.number(description: 'Green component value (0.0 - 1.0)'),
      'blue': Schema.number(description: 'Blue component value (0.0 - 1.0)'),
    },
  );

  List<Tool> get tools => [
    Tool.functionDeclarations([_setColor]),
  ];

  Map<String, Object?> handleFunctionCall(
    String name,
    Map<String, Object?> args,
  ) {
    final log = ref.read(logStateProvider.notifier);
    log.logFunctionCall(name, args);

    final results = switch (name) {
      'set_color' => _handleSetColor(args),
      _ => _handleUnknownFunction(name),
    };
    log.logFunctionResults(results);
    return results;
  }

  Map<String, Object?> _handleSetColor(Map<String, Object?> args) {
    final color = ref
        .read(colorStateProvider.notifier)
        .updateColor(
          red: _component(args['red']),
          green: _component(args['green']),
          blue: _component(args['blue']),
        );
    return {'success': true, 'current_color': color.toLLMContextMap()};
  }

  Map<String, Object?> _handleUnknownFunction(String name) {
    ref
        .read(logStateProvider.notifier)
        .logWarning('Unsupported function call $name');
    return {'success': false, 'reason': 'Unsupported function call $name'};
  }

  double _component(Object? value) =>
      ((value as num?) ?? 0).toDouble().clamp(0.0, 1.0);
}

final geminiToolsProvider = Provider<GeminiTools>(GeminiTools.new);
