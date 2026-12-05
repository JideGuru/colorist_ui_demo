import 'color_data.dart';

const _maxColorHistory = 10;

class ColorState {
  const ColorState({required this.currentColor, required this.colorHistory});

  const ColorState.initial()
    : currentColor = ColorData.white,
      colorHistory = const [];

  final ColorData currentColor;
  final List<ColorData> colorHistory;

  ColorState updateColor({
    required double red,
    required double green,
    required double blue,
  }) {
    final history = colorHistory.contains(currentColor)
        ? colorHistory
        : [currentColor, ...colorHistory];
    return ColorState(
      currentColor: ColorData(red: red, green: green, blue: blue),
      colorHistory: history.take(_maxColorHistory).toList(),
    );
  }

  ColorState selectColorFromHistory(int index) {
    if (index < 0 || index >= colorHistory.length) return this;

    final selected = colorHistory[index];
    final remaining = [...colorHistory]..removeAt(index);
    final history = [
      if (currentColor != selected && !remaining.contains(currentColor))
        currentColor,
      ...remaining,
    ];
    return ColorState(
      currentColor: selected,
      colorHistory: history.take(_maxColorHistory).toList(),
    );
  }
}
