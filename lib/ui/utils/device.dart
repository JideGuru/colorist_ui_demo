import 'package:material_ui/material_ui.dart';

enum DeviceType { phone, desktop }

extension DeviceContext on BuildContext {
  DeviceType get deviceType => MediaQuery.sizeOf(this).width <= 600
      ? DeviceType.phone
      : DeviceType.desktop;

  bool get isPhone => deviceType == DeviceType.phone;

  T responsive<T>({required T phone, required T desktop}) =>
      isPhone ? phone : desktop;
}
