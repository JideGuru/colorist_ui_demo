import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../providers/providers.dart';

class ColorInfo extends ConsumerWidget {
  const ColorInfo({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = ref.watch(colorStateProvider.select((s) => s.currentColor));

    return Column(
      spacing: 4,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 8,
          children: [
            _valueChip('R', color.red, Colors.red),
            _valueChip('G', color.green, Colors.green),
            _valueChip('B', color.blue, Colors.blue),
          ],
        ),
        Text(
          color.hexCode,
          style: const TextStyle(fontFamily: 'monospace', fontSize: 14),
        ),
      ],
    );
  }

  Widget _valueChip(String label, double value, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: color.withAlpha(50),
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: color.withAlpha(128)),
    ),
    child: Text(
      '$label: ${(value * 255).round()}',
      style: TextStyle(fontFamily: 'monospace', color: color.withAlpha(200)),
    ),
  );
}
