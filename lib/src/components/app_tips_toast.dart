import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';

class AppTipsToast extends StatelessWidget {
  const AppTipsToast({
    super.key,
    required this.message,
    this.showIcon = true,
  });

  final String message;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppDesignTokens.tipsBarDark,
        borderRadius: BorderRadius.circular(AppSpacing.lg),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: AppSpacing.base,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showIcon) ...[
              Icon(
                Icons.check_circle_rounded,
                size: 36,
                color: AppDesignTokens.success,
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
            Text(
              message,
              style: AppDesignTypography.displayR1(scheme.onInverseSurface),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
