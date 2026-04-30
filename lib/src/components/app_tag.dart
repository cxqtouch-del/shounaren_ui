import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart' show AppRadius;
import '../tokens/design_tokens.dart';

enum AppTagSize {
  small,
  large,
}

class AppTag extends StatelessWidget {
  const AppTag({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
    this.size = AppTagSize.small,
    this.maxWidth,
    this.selectedBackgroundColor,
    this.unselectedBackgroundColor,
    this.selectedTextColor,
    this.unselectedTextColor,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final AppTagSize size;
  final double? maxWidth;
  final Color? selectedBackgroundColor;
  final Color? unselectedBackgroundColor;
  final Color? selectedTextColor;
  final Color? unselectedTextColor;

  @override
  Widget build(BuildContext context) {
    final bg = selected
        ? (selectedBackgroundColor ?? AppDesignTokens.brand2)
        : (unselectedBackgroundColor ??
            AppDesignTokens.textTitle.withValues(alpha: 0.05));
    final fg = selected
        ? (selectedTextColor ?? AppDesignTokens.primary8)
        : (unselectedTextColor ?? AppDesignTokens.textTitle);
    final style = selected
        ? (size == AppTagSize.small
            ? AppDesignTypography.bodyB2(fg)
            : AppDesignTypography.displayB2(fg))
        : (size == AppTagSize.small
            ? AppDesignTypography.bodyR2(fg)
            : AppDesignTypography.displayR1(fg));

    final padding = size == AppTagSize.small
        ? const EdgeInsets.symmetric(horizontal: 12, vertical: 8)
        : const EdgeInsets.symmetric(horizontal: 10, vertical: 12);

    Widget child = Material(
      color: bg,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: padding,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ),
    );

    if (maxWidth != null) {
      child = ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth!),
        child: child,
      );
    }

    return child;
  }
}
