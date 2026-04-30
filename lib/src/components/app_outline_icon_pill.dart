import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';

class AppOutlineIconPill extends StatelessWidget {
  const AppOutlineIconPill({
    super.key,
    required this.onPressed,
    this.icon,
    this.iconWidget,
    required this.label,
    this.minimumHeight,
  });

  final VoidCallback onPressed;
  final IconData? icon;
  final Widget? iconWidget;
  final String label;
  final double? minimumHeight;

  @override
  Widget build(BuildContext context) {
    final hasLeading = iconWidget != null || icon != null;
    final Widget leading = iconWidget ??
        (icon != null
            ? Icon(icon, size: 16, color: AppDesignTokens.iconN1)
            : const SizedBox.shrink());

    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppDesignTokens.textTitle,
        side: BorderSide(color: AppDesignTokens.buttonSecondaryOutline),
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.base,
          vertical: minimumHeight != null ? 0 : AppSpacing.sm,
        ),
        minimumSize:
            minimumHeight != null ? Size(0, minimumHeight!) : Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hasLeading) leading,
          if (hasLeading) const SizedBox(width: AppSpacing.xs),
          Text(
            label,
            style: AppDesignTypography.bodyB1(AppDesignTokens.textTitle),
          ),
        ],
      ),
    );
  }
}
