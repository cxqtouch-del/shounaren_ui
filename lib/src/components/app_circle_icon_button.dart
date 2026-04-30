import 'package:flutter/material.dart';

import '../tokens/design_tokens.dart';

enum AppCircleIconButtonVariant {
  primary,
  secondary,
}

class AppCircleIconButton extends StatelessWidget {
  const AppCircleIconButton({
    super.key,
    this.icon,
    this.child,
    required this.onPressed,
    this.variant = AppCircleIconButtonVariant.secondary,
    this.iconSize = 26,
    this.size = 42,
  }) : assert(icon != null || child != null);

  final IconData? icon;
  final Widget? child;
  final VoidCallback? onPressed;
  final AppCircleIconButtonVariant variant;
  final double iconSize;
  final double size;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    switch (variant) {
      case AppCircleIconButtonVariant.primary:
        bg = AppDesignTokens.brand6;
        fg = Colors.white;
      case AppCircleIconButtonVariant.secondary:
        bg = AppDesignTokens.surface;
        fg = AppDesignTokens.iconN1;
    }

    final Widget content = child ?? Icon(icon!, size: iconSize, color: fg);

    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: bg,
        shape: const CircleBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Center(child: content),
        ),
      ),
    );
  }
}
