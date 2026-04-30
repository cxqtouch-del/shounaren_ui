import 'package:flutter/material.dart';

import 'app_fonts.dart';

@immutable
class AppTokenPalette {
  const AppTokenPalette({
    required this.bgBase,
    required this.surface,
    required this.gray2,
    required this.textTitle,
    required this.textCaption,
    required this.textPlaceholder,
    required this.textDisable,
    required this.iconN1,
    required this.iconN3,
    required this.iconDisable,
    required this.primary1,
    required this.primary2,
    required this.primary3,
    required this.primary5,
    required this.brand6,
    required this.primary8,
    required this.success,
    required this.danger,
    required this.green2,
    required this.green8,
    required this.red2,
    required this.red8,
    required this.lowStockBg,
    required this.lowStockFg,
    required this.warmingText,
    required this.switchTrackOff,
    required this.lineDefault,
    required this.buttonSecondaryOutline,
    required this.fillFocus10,
    required this.fillDisabled,
    required this.tipsBarDark,
  });

  final Color bgBase;
  final Color surface;
  final Color gray2;
  final Color textTitle;
  final Color textCaption;
  final Color textPlaceholder;
  final Color textDisable;
  final Color iconN1;
  final Color iconN3;
  final Color iconDisable;
  final Color primary1;
  final Color primary2;
  final Color primary3;
  final Color primary5;
  final Color brand6;
  final Color primary8;
  final Color success;
  final Color danger;
  final Color green2;
  final Color green8;
  final Color red2;
  final Color red8;
  final Color lowStockBg;
  final Color lowStockFg;
  final Color warmingText;
  final Color switchTrackOff;
  final Color lineDefault;
  final Color buttonSecondaryOutline;
  final Color fillFocus10;
  final Color fillDisabled;
  final Color tipsBarDark;
}

abstract final class AppDesignTokens {
  static const AppTokenPalette light = AppTokenPalette(
    bgBase: Color(0xFFEFEBF5),
    surface: Color(0xFFFFFFFF),
    gray2: Color(0xFFF5F2F7),
    textTitle: Color(0xFF0D0C0F),
    textCaption: Color(0xB30D0C0F),
    textPlaceholder: Color(0x800D0C0F),
    textDisable: Color(0x4D0D0C0F),
    iconN1: Color(0xE60D0C0F),
    iconN3: Color(0x800D0C0F),
    iconDisable: Color(0x330D0C0F),
    primary1: Color(0xFFF5F0FF),
    primary2: Color(0xFFE2D7FF),
    primary3: Color(0xFFC0ACFD),
    primary5: Color(0xFF6C52E3),
    brand6: Color(0xFF432AD5),
    primary8: Color(0xFF170D8B),
    success: Color(0xFF1DB680),
    danger: Color(0xFFC72520),
    green2: Color(0xFFBDEFD9),
    green8: Color(0xFF005D46),
    red2: Color(0xFFFFD6D6),
    red8: Color(0xFF680000),
    lowStockBg: Color(0xFFFFEDCF),
    lowStockFg: Color(0xFF9F4400),
    warmingText: Color(0xFFF27F1C),
    switchTrackOff: Color(0x1A0D0C0F),
    lineDefault: Color(0x1A0D0C0F),
    buttonSecondaryOutline: Color(0x330D0C0F),
    fillFocus10: Color(0x1A0D0C0F),
    fillDisabled: Color(0x330D0C0F),
    tipsBarDark: Color(0xFF1B1924),
  );

  static const AppTokenPalette dark = AppTokenPalette(
    bgBase: Color(0xFF19191A),
    surface: Color(0xFF232324),
    gray2: Color(0xFF373738),
    textTitle: Color(0xE6F6F6F6),
    textCaption: Color(0x80F6F6F6),
    textPlaceholder: Color(0x59F6F6F6),
    textDisable: Color(0x33F6F6F6),
    iconN1: Color(0xBFF6F6F6),
    iconN3: Color(0x59F6F6F6),
    iconDisable: Color(0x26F6F6F6),
    primary1: Color(0xFF161326),
    primary2: Color(0xFF292549),
    primary3: Color(0xFF221B4E),
    primary5: Color(0xFF342292),
    brand6: Color(0xFF5F4CD9),
    primary8: Color(0xFF9078E5),
    success: Color(0xFF0A7652),
    danger: Color(0xFF810606),
    green2: Color(0xFF0F3028),
    green8: Color(0xFF3DBC8C),
    red2: Color(0xFF340F10),
    red8: Color(0xFFCA4A42),
    lowStockBg: Color(0xFF3C210F),
    lowStockFg: Color(0xFFE5984A),
    warmingText: Color(0xFF924407),
    switchTrackOff: Color(0x14F6F6F6),
    lineDefault: Color(0x14F6F6F6),
    buttonSecondaryOutline: Color(0x26F6F6F6),
    fillFocus10: Color(0x14F6F6F6),
    fillDisabled: Color(0x26F6F6F6),
    tipsBarDark: Color(0xFF1B1924),
  );

  static Brightness _activeBrightness = Brightness.light;

  static void syncBrightness(Brightness brightness) {
    _activeBrightness = brightness;
  }

  static AppTokenPalette resolve(Brightness brightness) {
    return brightness == Brightness.dark ? dark : light;
  }

  static AppTokenPalette of(BuildContext context) {
    return resolve(Theme.of(context).brightness);
  }

  static AppTokenPalette get _current => resolve(_activeBrightness);

  static Color get bgBase => _current.bgBase;
  static Color get surface => _current.surface;
  static Color get gray2 => _current.gray2;
  static Color get textTitle => _current.textTitle;
  static Color get textCaption => _current.textCaption;
  static Color get textPlaceholder => _current.textPlaceholder;
  static Color get textDisable => _current.textDisable;
  static Color get iconN1 => _current.iconN1;
  static Color get iconN3 => _current.iconN3;
  static Color get iconStrong => iconN1;
  static Color get iconDisable => _current.iconDisable;
  static Color get primary1 => _current.primary1;
  static Color get primary2 => _current.primary2;
  static Color get brand2 => primary2;
  static Color get primary3 => _current.primary3;
  static Color get primary5 => _current.primary5;
  static Color get brand6 => _current.brand6;
  static Color get primary8 => _current.primary8;
  static Color get success => _current.success;
  static Color get danger => _current.danger;
  static Color get green2 => _current.green2;
  static Color get green8 => _current.green8;
  static Color get red2 => _current.red2;
  static Color get red8 => _current.red8;
  static Color get lowStockBg => _current.lowStockBg;
  static Color get lowStockFg => _current.lowStockFg;
  static Color get warmingContent => lowStockFg;
  static Color get warmingText => _current.warmingText;
  static Color get switchTrackOff => _current.switchTrackOff;
  static Color get lineDefault => _current.lineDefault;
  static Color get buttonPrimaryFill => brand6;
  static Color get buttonSecondaryOutline => _current.buttonSecondaryOutline;
  static Color get fillFocus10 => _current.fillFocus10;
  static Color get fillDisabled => _current.fillDisabled;
  static Color get tipsBarDark => _current.tipsBarDark;

  static List<BoxShadow> shadowDown({double opacity = 0.12}) => [
        BoxShadow(
          color: Colors.black.withValues(alpha: opacity),
          blurRadius: 40,
          offset: const Offset(0, 8),
        ),
      ];

  static const List<BoxShadow> shadowDown2 = [
    BoxShadow(
      color: Color(0x1F0D0C0F),
      offset: Offset(0, 2),
      blurRadius: 4,
      spreadRadius: 4,
    ),
  ];

  static const List<BoxShadow> cardShadowLight = [
    BoxShadow(
      color: Color(0x0A0D0C0F),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
}

class AppDesignTokenSync extends StatelessWidget {
  const AppDesignTokenSync({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    AppDesignTokens.syncBrightness(Theme.of(context).brightness);
    return child;
  }
}

abstract final class AppDesignTypography {
  static const TextStyle _base = TextStyle(
    fontFamily: AppFonts.geist,
    fontFamilyFallback: AppFonts.cjkFallback,
  );

  static TextStyle displayB4(Color color) => _base.copyWith(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.3846,
        color: color,
      );

  static TextStyle displayB2(Color color) => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 26 / 18,
        color: color,
      );

  static TextStyle displayB1(Color color) => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 24 / 16,
        color: color,
      );

  static TextStyle displayR1(Color color) => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
        color: color,
      );

  static TextStyle bodyB1(Color color) => _base.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        height: 19 / 13,
        color: color,
      );

  static TextStyle numR5(Color color) => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 26 / 18,
        color: color,
      );

  static TextStyle bodyB3(Color color) => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        height: 1.4667,
        color: color,
      );

  static TextStyle bodyB2(Color color) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1.4286,
        color: color,
      );

  static TextStyle bodyR2(Color color) => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.4286,
        color: color,
      );

  static TextStyle bodyR1(Color color) => _base.copyWith(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.4615,
        color: color,
      );

  static TextStyle noteR1(Color color) => _base.copyWith(
        fontSize: 10,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: color,
      );

  static TextStyle noteR2(Color color) => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle statNumber(Color color) => _base.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.3,
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle numB6(Color color) => _base.copyWith(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 1.2857,
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle numR4(Color color) => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: color,
      );

  static TextStyle numR3(Color color) => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.4667,
        color: color,
      );

  static TextStyle numB3(Color color) => _base.copyWith(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.2222,
        color: color,
        letterSpacing: -0.3,
      );

  static TextStyle itemCardQuantity(Color color) => _base.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.0,
        color: color,
        letterSpacing: -0.35,
      );

  static TextStyle statDelta(Color color) => _base.copyWith(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        height: 1.4667,
        color: color,
      );
}
