import 'package:material_ui/material_ui.dart';

class ColorData {
  const ColorData({required this.red, required this.green, required this.blue})
    : assert(red >= 0.0 && red <= 1.0),
      assert(green >= 0.0 && green <= 1.0),
      assert(blue >= 0.0 && blue <= 1.0);

  final double red;
  final double green;
  final double blue;

  static const white = ColorData(red: 1.0, green: 1.0, blue: 1.0);

  Color get color => Color.from(alpha: 1.0, red: red, green: green, blue: blue);

  String get hexCode => '#${_hex(red)}${_hex(green)}${_hex(blue)}';

  Map<String, Object?> toLLMContextMap() => {
    'red': red,
    'green': green,
    'blue': blue,
    'hexCode': hexCode,
  };

  static String _hex(double value) =>
      (value * 255).round().toRadixString(16).padLeft(2, '0');

  @override
  bool operator ==(Object other) =>
      other is ColorData &&
      other.red == red &&
      other.green == green &&
      other.blue == blue;

  @override
  int get hashCode => Object.hash(red, green, blue);
}
