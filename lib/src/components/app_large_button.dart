import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';

enum AppLargeButtonStyle {
  primary,
  secondary,
}

class AppLargeButton extends StatelessWidget {
  const AppLargeButton({
    super.key,
    required this.label,
    this.onPressed,
    this.style = AppLargeButtonStyle.primary,
    this.showIcon = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppLargeButtonStyle style;
  final bool showIcon;

  static const EdgeInsets _padding =
      EdgeInsets.symmetric(horizontal: 56, vertical: 12);

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;

    final Color bg;
    final Color fg;
    final BorderSide? side;

    switch (style) {
      case AppLargeButtonStyle.primary:
        bg = enabled
            ? AppDesignTokens.buttonPrimaryFill
            : AppDesignTokens.fillDisabled;
        fg = AppDesignTokens.surface;
        side = null;
      case AppLargeButtonStyle.secondary:
        bg = AppDesignTokens.surface;
        fg = enabled ? AppDesignTokens.textTitle : AppDesignTokens.textDisable;
        side = BorderSide(
          color: AppDesignTokens.buttonSecondaryOutline,
          width: 1,
        );
    }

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
            padding: _padding,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (showIcon) ...[
                  Icon(Icons.add_rounded, size: 18, color: fg),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Text(
                  label,
                  style: AppDesignTypography.bodyB3(fg),
                  strutStyle: const StrutStyle(
                    fontSize: 15,
                    height: 22 / 15,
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
