import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../utils/builders.dart';

class LogView extends ConsumerStatefulWidget {
  const LogView({super.key});

  @override
  ConsumerState<LogView> createState() => _LogViewState();
}

class _LogViewState extends ConsumerState<LogView> {
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final entries = ref.watch(logStateProvider);

    ref.listen(logStateProvider, (_, _) {
      scrollToBottomAfterFrame(_scrollController);
    });

    if (entries.isEmpty) {
      return Center(child: placeholderText('No log entries yet'));
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(bottom: 16),
      itemCount: entries.length,
      itemBuilder: (context, index) => _entry(entries[index]),
    );
  }

  Widget _entry(LogEntry entry) {
    final textColor = _textColor(entry);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: tintedBox(_accentColor(entry)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          _monospace(
            '${_formatTime(entry.timestamp)} - ${entry.author.name.toUpperCase()}',
            color: textColor,
            size: 12,
            bold: true,
          ),
          _monospace(entry.content, color: textColor.withAlpha(230), size: 13),
        ],
      ),
    );
  }

  Widget _monospace(
    String text, {
    required Color color,
    required double size,
    bool bold = false,
  }) => Text(
    text,
    style: TextStyle(
      fontFamily: 'monospace',
      fontSize: size,
      color: color,
      fontWeight: bold ? FontWeight.bold : null,
    ),
  );

  String _formatTime(DateTime time) => [
    time.hour,
    time.minute,
    time.second,
  ].map((part) => part.toString().padLeft(2, '0')).join(':');

  Color _accentColor(LogEntry entry) {
    final colorScheme = ColorScheme.of(context);
    return switch (entry.type) {
      LogEntryType.error => Colors.red,
      LogEntryType.warning => Colors.orange,
      LogEntryType.info => Colors.blue,
      LogEntryType.text => switch (entry.author) {
        LogEntryRole.user => colorScheme.primary,
        LogEntryRole.llm => colorScheme.tertiary,
        LogEntryRole.tool => Colors.green,
        LogEntryRole.app => colorScheme.secondary,
      },
    };
  }

  Color _textColor(LogEntry entry) => switch (entry.type) {
    LogEntryType.error => Colors.red.shade800,
    LogEntryType.warning => Colors.orange.shade800,
    LogEntryType.info => Colors.blue.shade800,
    LogEntryType.text => ColorScheme.of(context).onSurface,
  };
}
