import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';
import 'app_circle_icon_button.dart';

class AppBottomFloatSheet extends StatelessWidget {
  const AppBottomFloatSheet({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: scheme.surface,
      borderRadius: const BorderRadius.vertical(
        top: Radius.circular(AppSpacing.xxl),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.base,
          AppSpacing.lg,
          AppSpacing.xl,
        ),
        child: child,
      ),
    );
  }
}

class AppFloatSheetHeader extends StatelessWidget {
  const AppFloatSheetHeader({
    super.key,
    required this.title,
    required this.onClose,
    this.trailing,
  });

  final String title;
  final VoidCallback onClose;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppDesignTypography.displayB2(scheme.onSurface),
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: AppSpacing.sm),
          trailing!,
        ],
        AppCircleIconButton(
          icon: Icons.close_rounded,
          variant: AppCircleIconButtonVariant.secondary,
          onPressed: onClose,
        ),
      ],
    );
  }
}
