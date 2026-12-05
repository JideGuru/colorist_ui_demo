import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/models.dart';

class ColorStateNotifier extends Notifier<ColorState> {
  @override
  ColorState build() => const ColorState.initial();

  ColorData updateColor({
    required double red,
    required double green,
    required double blue,
  }) {
    state = state.updateColor(red: red, green: green, blue: blue);
    return state.currentColor;
  }

  void selectColorFromHistory(int index) {
    state = state.selectColorFromHistory(index);
  }
}

final colorStateProvider = NotifierProvider<ColorStateNotifier, ColorState>(
  ColorStateNotifier.new,
);
