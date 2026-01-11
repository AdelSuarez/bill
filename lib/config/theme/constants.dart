import 'dart:ui';

enum AppColor { primary, background }

extension AppColorValue on AppColor {
  Color get value {
    switch (this) {
      case AppColor.primary:
        return const Color(0xFF45B069);
      case AppColor.background:
        return const Color(0xFFeeeeee);
    }
  }
}
