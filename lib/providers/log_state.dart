import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';

class LogStateNotifier extends Notifier<List<LogEntry>> {
  @override
  List<LogEntry> build() => const [];

  void logUserText(String content) => _add(LogEntry.userText(content));

  void logLlmText(String content) => _add(LogEntry.llmText(content));

  void logFunctionCall(String name, Map<String, Object?> args) =>
      _add(LogEntry.functionCall(name, args));

  void logFunctionResults(Map<String, Object?> results) =>
      _add(LogEntry.functionResults(results));

  void logError(Object error, {StackTrace? st}) =>
      _add(LogEntry.error(error, st: st));

  void logWarning(String warning) => _add(LogEntry.warning(warning));

  void logInfo(String info) => _add(LogEntry.info(info));

  void _add(LogEntry entry) {
    state = [...state, entry];
  }
}

final logStateProvider = NotifierProvider<LogStateNotifier, List<LogEntry>>(
  LogStateNotifier.new,
);
