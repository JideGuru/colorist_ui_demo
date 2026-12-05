import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../models/models.dart';
import '../../providers/providers.dart';
import '../utils/builders.dart';
import '../utils/device.dart';

typedef ColorSelectionCallback = void Function(ColorData color);

class ColorHistory extends ConsumerWidget {
  const ColorHistory({super.key, this.onColorSelected});

  final ColorSelectionCallback? onColorSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(colorStateProvider.select((s) => s.colorHistory));

    if (history.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: placeholderText('No color history yet'),
      );
    }

    return SizedBox(
      height: context.responsive(phone: 60, desktop: 50),
      child: Center(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            spacing: 8,
            children: [
              for (final (index, color) in history.indexed)
                _thumbnail(context, color, () {
                  ref
                      .read(colorStateProvider.notifier)
                      .selectColorFromHistory(index);
                  onColorSelected?.call(color);
                }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _thumbnail(BuildContext context, ColorData color, VoidCallback onTap) {
    final size = context.responsive<double>(phone: 48, desktop: 40);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color.color,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: Colors.grey.shade300),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              spreadRadius: 1,
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
      ),
    );
  }
}
