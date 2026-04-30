import 'package:flutter/material.dart';

import '../tokens/design_tokens.dart';

class AppCheckCircle extends StatelessWidget {
  const AppCheckCircle({
    super.key,
    required this.selected,
    this.size = 20,
  });

  final bool selected;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: selected ? AppDesignTokens.brand6 : Colors.transparent,
        border: selected
            ? null
            : Border.all(
                color: AppDesignTokens.buttonSecondaryOutline,
                width: 1.5,
              ),
      ),
      child: selected
          ? Icon(
              Icons.done_rounded,
              size: size * 0.72,
              color: AppDesignTokens.surface,
            )
          : null,
    );
  }
}
