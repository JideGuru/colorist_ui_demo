enum MessageRole { user, llm }

enum MessageState { complete, streaming }

class Message {
  Message({required this.content, required this.role, required this.state})
    : id = '${DateTime.now().microsecondsSinceEpoch}-${_counter++}';

  const Message._(this.id, this.content, this.role, this.state);

  static int _counter = 0;

  final String id;
  final String content;
  final MessageRole role;
  final MessageState state;

  Message copyWith({String? content, MessageState? state}) =>
      Message._(id, content ?? this.content, role, state ?? this.state);
}
