import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum AppSvgIconSource {
  asset,
  network,
}

@immutable
class AppSvgIconData {
  const AppSvgIconData.asset(this.path) : source = AppSvgIconSource.asset;
  const AppSvgIconData.network(this.path) : source = AppSvgIconSource.network;

  final String path;
  final AppSvgIconSource source;
}

class AppSvgIcon extends StatelessWidget {
  const AppSvgIcon(
    this.path, {
    super.key,
    this.source = AppSvgIconSource.asset,
    this.size = 24,
    this.color,
    this.fit = BoxFit.contain,
    this.semanticLabel,
  });

  const AppSvgIcon.network(
    String url, {
    super.key,
    this.size = 24,
    this.color,
    this.fit = BoxFit.contain,
    this.semanticLabel,
  })  : path = url,
        source = AppSvgIconSource.network;

  AppSvgIcon.fromData(
    AppSvgIconData data, {
    super.key,
    this.size = 24,
    this.color,
    this.fit = BoxFit.contain,
    this.semanticLabel,
  })  : path = data.path,
        source = data.source;

  final String path;
  final AppSvgIconSource source;
  final double size;
  final Color? color;
  final BoxFit fit;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colorFilter =
        color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null;

    switch (source) {
      case AppSvgIconSource.asset:
        return SvgPicture.asset(
          path,
          width: size,
          height: size,
          fit: fit,
          colorFilter: colorFilter,
          semanticsLabel: semanticLabel,
        );
      case AppSvgIconSource.network:
        return SvgPicture.network(
          path,
          width: size,
          height: size,
          fit: fit,
          colorFilter: colorFilter,
          semanticsLabel: semanticLabel,
        );
    }
  }
}
