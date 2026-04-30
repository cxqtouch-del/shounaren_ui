import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';

enum AppPillButtonStyle {
  primary,
  secondary,
  secondaryHighlight,
  delete,
  ddelete,
}

enum AppPillButtonSize {
  large,
  middle,
  mmiddle,
}

class AppPillButton extends StatelessWidget {
  const AppPillButton({
    super.key,
    required this.label,
    this.onPressed,
    this.style = AppPillButtonStyle.primary,
    this.size = AppPillButtonSize.large,
    this.showIcon = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppPillButtonStyle style;
  final AppPillButtonSize size;
  final bool showIcon;

  bool get _isLarge => size == AppPillButtonSize.large;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;
    final padding = _isLarge
        ? const EdgeInsets.symmetric(horizontal: 56, vertical: 12)
        : const EdgeInsets.symmetric(horizontal: 16, vertical: 8);

    final Color bg;
    final Color fg;
    final BorderSide? side;
    switch (style) {
      case AppPillButtonStyle.primary:
        bg = enabled
            ? AppDesignTokens.buttonPrimaryFill
            : AppDesignTokens.fillDisabled;
        fg = AppDesignTokens.surface;
        side = null;
      case AppPillButtonStyle.secondary:
        bg = AppDesignTokens.surface;
        fg = enabled ? AppDesignTokens.textTitle : AppDesignTokens.textDisable;
        side = BorderSide(
          color: AppDesignTokens.buttonSecondaryOutline,
          width: 1,
        );
      case AppPillButtonStyle.secondaryHighlight:
        bg = AppDesignTokens.surface;
        fg = AppDesignTokens.brand6;
        side = BorderSide(color: AppDesignTokens.brand6, width: 1);
      case AppPillButtonStyle.delete:
      case AppPillButtonStyle.ddelete:
        bg = AppDesignTokens.surface;
        fg = AppDesignTokens.red8;
        side = BorderSide(color: AppDesignTokens.red2, width: 1);
    }

    final iconSz = _isLarge ? 18.0 : 16.0;
    final textStyle = _isLarge
        ? AppDesignTypography.bodyB3(fg)
        : AppDesignTypography.bodyB1(fg);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(100),
        splashColor: AppDesignTokens.fillFocus10,
        highlightColor: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(100),
            border: side != null ? Border.fromBorderSide(side) : null,
          ),
          child: Padding(
            padding: padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (showIcon) ...[
                  Icon(Icons.add_rounded, size: iconSz, color: fg),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Text(
                  label,
                  style: textStyle,
                  strutStyle: StrutStyle(
                    fontSize: _isLarge ? 15 : 13,
                    height: _isLarge ? 22 / 15 : 19 / 13,
                    leading: 0,
                    forceStrutHeight: true,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
