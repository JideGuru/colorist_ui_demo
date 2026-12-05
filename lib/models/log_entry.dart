import 'dart:convert';

import 'package:characters/characters.dart';

enum LogEntryType { text, error, warning, info }

enum LogEntryRole { user, llm, app, tool }

class LogEntry {
  LogEntry({required this.content, required this.author, required this.type})
    : timestamp = DateTime.now();

  LogEntry.userText(String content)
    : this(
        content: _truncate(content),
        author: LogEntryRole.user,
        type: LogEntryType.text,
      );

  LogEntry.llmText(String content)
    : this(
        content: _truncate(content),
        author: LogEntryRole.llm,
        type: LogEntryType.text,
      );

  LogEntry.functionCall(String name, Map<String, Object?> args)
    : this(
        content: '$name(${json.encode(args)})',
        author: LogEntryRole.llm,
        type: LogEntryType.info,
      );

  LogEntry.functionResults(Map<String, Object?> results)
    : this(
        content: 'Result: ${json.encode(results)}',
        author: LogEntryRole.tool,
        type: LogEntryType.info,
      );

  LogEntry.error(Object error, {StackTrace? st})
    : this(
        content: st == null ? '$error' : '$error\n$st',
        author: LogEntryRole.app,
        type: LogEntryType.error,
      );

  LogEntry.warning(String content)
    : this(
        content: content,
        author: LogEntryRole.app,
        type: LogEntryType.warning,
      );

  LogEntry.info(String content)
    : this(content: content, author: LogEntryRole.app, type: LogEntryType.info);

  final String content;
  final LogEntryRole author;
  final LogEntryType type;
  final DateTime timestamp;

  static String _truncate(String text) =>
      text.characters.length > 50 ? '${text.characters.take(50)}...' : text;
}
