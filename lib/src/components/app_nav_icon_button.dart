import 'package:flutter/material.dart';

import 'app_svg_icon.dart';

class AppNavIconButton extends StatelessWidget {
  const AppNavIconButton({
    super.key,
    required this.assetPath,
    required this.onPressed,
    this.source = AppSvgIconSource.asset,
    this.height = 48,
    this.semanticLabel,
    this.tapExtent,
    this.iconSize,
  });

  const AppNavIconButton.network({
    super.key,
    required String url,
    required this.onPressed,
    this.height = 48,
    this.semanticLabel,
    this.tapExtent,
    this.iconSize,
  })  : assetPath = url,
        source = AppSvgIconSource.network;

  final String assetPath;
  final AppSvgIconSource source;
  final VoidCallback? onPressed;
  final double height;
  final String? semanticLabel;
  final double? tapExtent;
  final double? iconSize;

  static double displayWidthFor(String _, {double height = 48}) {
    return height;
  }

  @override
  Widget build(BuildContext context) {
    final draw = iconSize ?? tapExtent ?? height;
    final icon = AppSvgIcon(
      assetPath,
      source: source,
      size: draw,
      fit: BoxFit.fill,
      semanticLabel: semanticLabel,
    );
    final Widget child = tapExtent != null
        ? SizedBox(
            width: tapExtent,
            height: tapExtent,
            child: Center(child: icon),
          )
        : icon;

    return Semantics(
      label: semanticLabel,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: child,
      ),
    );
  }
}
