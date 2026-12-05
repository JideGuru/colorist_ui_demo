import 'package:material_ui/material_ui.dart';

Widget placeholderText(String text) => Text(
  text,
  textAlign: TextAlign.center,
  style: const TextStyle(color: Colors.grey, fontStyle: FontStyle.italic),
);

BoxDecoration tintedBox(Color color, {double radius = 4}) => BoxDecoration(
  color: color.withAlpha(25),
  borderRadius: BorderRadius.circular(radius),
  border: Border.all(color: color.withAlpha(50)),
);

void scrollToBottomAfterFrame(ScrollController controller) {
  WidgetsBinding.instance.addPostFrameCallback((_) {
    if (!controller.hasClients) return;
    controller.animateTo(
      controller.position.maxScrollExtent,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  });
}
