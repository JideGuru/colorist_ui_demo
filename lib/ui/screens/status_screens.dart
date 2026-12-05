import 'package:material_ui/material_ui.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) =>
      _statusScaffold([const CircularProgressIndicator(), Text(message)]);
}

class ErrorScreen extends StatelessWidget {
  const ErrorScreen({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) => _statusScaffold([
    const Icon(Icons.error_outlined, size: 48, color: Colors.red),
    Text('Error initializing app', style: TextTheme.of(context).headlineMedium),
    SelectableText('$error', textAlign: TextAlign.center),
  ]);
}

Widget _statusScaffold(List<Widget> children) => Scaffold(
  body: Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        spacing: 16,
        children: children,
      ),
    ),
  ),
);
