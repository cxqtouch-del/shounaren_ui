/// Geist is used for Latin text and numbers. CJK glyphs fall back to
/// platform fonts in order.
abstract final class AppFonts {
  static const String geist = 'Geist';

  static const List<String> cjkFallback = [
    'PingFang SC',
    'Hiragino Sans GB',
    'Heiti SC',
    'Microsoft YaHei',
    'Noto Sans CJK SC',
  ];
}
