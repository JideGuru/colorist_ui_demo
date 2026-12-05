import 'package:colorist_ui_demo/main.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('echoes a sent message', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MainApp()));

    expect(find.text('Describe a color to get started'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'sunset orange');
    await tester.testTextInput.receiveAction(TextInputAction.send);
    await tester.pumpAndSettle();

    expect(find.byType(MarkdownBody), findsNWidgets(2));
    expect(find.text('No log entries yet'), findsNothing);
  });
}
