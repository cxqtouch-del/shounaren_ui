import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';

class AppSheetAlert extends StatelessWidget {
  const AppSheetAlert({
    super.key,
    required this.title,
    this.message,
    this.middle,
    this.middleBottomSpacing = AppSpacing.sm,
    this.actionsTopSpacing = 26,
    required this.cancelLabel,
    required this.confirmLabel,
    this.onCancel,
    this.onConfirm,
    this.confirmIsDanger = false,
    this.actionsDirection = Axis.horizontal,
    this.extraActions = const <AppSheetAlertAction>[],
  });

  final String title;
  final String? message;
  final Widget? middle;
  final double middleBottomSpacing;
  final double actionsTopSpacing;
  final String cancelLabel;
  final String confirmLabel;
  final VoidCallback? onCancel;
  final VoidCallback? onConfirm;
  final bool confirmIsDanger;
  final Axis actionsDirection;
  final List<AppSheetAlertAction> extraActions;

  static const double _radius = 34;

  @override
  Widget build(BuildContext context) {
    final actions = <AppSheetAlertAction>[
      AppSheetAlertAction(
        label: cancelLabel,
        foreground: AppDesignTokens.textTitle,
        onTap: onCancel,
      ),
      AppSheetAlertAction(
        label: confirmLabel,
        foreground:
            confirmIsDanger ? AppDesignTokens.danger : AppDesignTokens.brand6,
        onTap: onConfirm,
      ),
      ...extraActions,
    ];

    return Material(
      color: Colors.transparent,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 300),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: AppDesignTokens.gray2,
            borderRadius: BorderRadius.circular(_radius),
            boxShadow: AppDesignTokens.cardShadowLight,
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppDesignTypography.displayB2(
                          AppDesignTokens.textTitle,
                        ),
                      ),
                      if (message != null && message!.isNotEmpty) ...[
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          message!,
                          style: AppDesignTypography.displayR1(
                            AppDesignTokens.textCaption,
                          ),
                        ),
                      ],
                      if (middle != null) ...[
                        const SizedBox(height: AppSpacing.sm),
                        middle!,
                        SizedBox(height: middleBottomSpacing),
                      ],
                    ],
                  ),
                ),
                SizedBox(height: actionsTopSpacing),
                Flex(
                  direction: actionsDirection,
                  children: [
                    for (var i = 0; i < actions.length; i++) ...[
                      if (actionsDirection == Axis.horizontal)
                        Expanded(
                          child: _SheetAlertButton(
                            label: actions[i].label,
                            foreground: actions[i].foreground,
                            onTap: actions[i].onTap,
                          ),
                        )
                      else
                        _SheetAlertButton(
                          label: actions[i].label,
                          foreground: actions[i].foreground,
                          onTap: actions[i].onTap,
                        ),
                      if (i != actions.length - 1)
                        SizedBox(
                          width: actionsDirection == Axis.horizontal ? 10 : 0,
                          height: actionsDirection == Axis.vertical ? 10 : 0,
                        ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AppSheetAlertInputSlot extends StatelessWidget {
  const AppSheetAlertInputSlot({
    super.key,
    required this.placeholder,
    required this.counterText,
  });

  final String placeholder;
  final String counterText;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppDesignTokens.fillFocus10,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Expanded(
              child: Text(
                placeholder,
                style: AppDesignTypography.displayR1(
                  AppDesignTokens.textPlaceholder,
                ),
              ),
            ),
            Text(
              counterText,
              style: AppDesignTypography.bodyR2(
                AppDesignTokens.textPlaceholder,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AppSheetAlertAction {
  const AppSheetAlertAction({
    required this.label,
    required this.foreground,
    this.onTap,
  });

  final String label;
  final Color foreground;
  final VoidCallback? onTap;
}

class _SheetAlertButton extends StatelessWidget {
  const _SheetAlertButton({
    required this.label,
    required this.foreground,
    this.onTap,
  });

  final String label;
  final Color foreground;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(100),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(100),
        child: Ink(
          decoration: BoxDecoration(
            color: AppDesignTokens.fillFocus10,
            borderRadius: BorderRadius.circular(100),
          ),
          child: SizedBox(
            height: 48,
            child: Center(
              child: Text(
                label,
                style: AppDesignTypography.displayB1(foreground),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
