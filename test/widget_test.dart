import 'package:colorist_ui/colorist_ui.dart';
import 'package:colorist_ui_demo/main.dart';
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

  test('set_color updates the current color', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final result = container.read(geminiToolsProvider).handleFunctionCall(
      'set_color',
      {'red': 1.0, 'green': 0.5, 'blue': 0.25},
    );

    expect(result['success'], isTrue);
    expect(container.read(colorStateProvider).currentColor.hexCode, '#ff8040');
  });

  test('unknown functions are reported as failures', () {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    final result = container
        .read(geminiToolsProvider)
        .handleFunctionCall('make_coffee', {});

    expect(result['success'], isFalse);
  });
}
