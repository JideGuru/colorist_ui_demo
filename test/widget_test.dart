import 'package:colorist_ui_demo/main.dart';
import 'package:colorist_ui_demo/models/models.dart';
import 'package:colorist_ui_demo/providers/providers.dart';
import 'package:colorist_ui_demo/services/gemini_tools.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows setup error when Firebase is not configured', (
    tester,
  ) async {
    await tester.pumpWidget(const ProviderScope(child: MainApp()));
    await tester.pumpAndSettle();

    expect(find.text('Error initializing app'), findsOneWidget);
  });

  test('set_color updates the current color and history', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final result = container.read(geminiToolsProvider).handleFunctionCall(
      'set_color',
      {'red': 1.0, 'green': 0.5, 'blue': 0.25},
    );
    final state = container.read(colorStateProvider);

    expect(result['success'], isTrue);
    expect(state.currentColor.hexCode, '#ff8040');
    expect(state.colorHistory, [ColorData.white]);
  });

  test('unknown functions are reported as failures', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final result = container
        .read(geminiToolsProvider)
        .handleFunctionCall('make_coffee', {});

    expect(result['success'], isFalse);
    expect(container.read(logStateProvider).last.type, LogEntryType.info);
  });
}
