import 'package:flutter/material.dart';

import '../tokens/app_spacing.dart';
import '../tokens/design_tokens.dart';
import 'app_svg_icon.dart';

enum AppDockSelection {
  home,
  stats,
}

class AppDockNavigationBar extends StatelessWidget {
  const AppDockNavigationBar({
    super.key,
    required this.selection,
    required this.onHome,
    required this.onAdd,
    required this.onStats,
    this.homeIcon = const AppSvgIconData.asset('assets/icons/bar:home.svg'),
    this.statsIcon =
        const AppSvgIconData.asset('assets/icons/bar:statistics.svg'),
    this.addIcon = const AppSvgIconData.asset('assets/icons/bar:add.svg'),
  });

  final AppDockSelection selection;
  final VoidCallback onHome;
  final VoidCallback onAdd;
  final VoidCallback onStats;
  final AppSvgIconData homeIcon;
  final AppSvgIconData statsIcon;
  final AppSvgIconData addIcon;

  static const double _pillWidth = 188;
  static const double _barHeight = 60;
  static const double dockVerticalStackHeight =
      AppSpacing.sm + _barHeight + AppSpacing.sm;
  static const double _pillRadius = 40;
  static const double _innerPadding = 6;
  static const double _fabSize = 60;
  static const double _gap = 16;
  static const EdgeInsets _tabPadding =
      EdgeInsets.symmetric(horizontal: 28, vertical: 8);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pillBg = isDark
        ? Theme.of(context).colorScheme.surface
        : AppDesignTokens.surface;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.base,
        AppSpacing.sm,
        AppSpacing.base,
        AppSpacing.sm,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: _pillWidth,
            height: _barHeight,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: pillBg,
                borderRadius: BorderRadius.circular(_pillRadius),
                boxShadow: AppDesignTokens.shadowDown(),
              ),
              child: Padding(
                padding: const EdgeInsets.all(_innerPadding),
                child: Row(
                  children: [
                    Expanded(
                      child: _DockTab(
                        selected: selection == AppDockSelection.home,
                        icon: homeIcon,
                        onTap: onHome,
                        padding: _tabPadding,
                      ),
                    ),
                    Expanded(
                      child: _DockTab(
                        selected: selection == AppDockSelection.stats,
                        icon: statsIcon,
                        onTap: onStats,
                        padding: _tabPadding,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: _gap),
          _FabAdd(
            size: _fabSize,
            icon: addIcon,
            backgroundColor: pillBg,
            onTap: onAdd,
          ),
        ],
      ),
    );
  }
}

class _DockTab extends StatelessWidget {
  const _DockTab({
    required this.selected,
    required this.icon,
    required this.onTap,
    required this.padding,
  });

  final bool selected;
  final AppSvgIconData icon;
  final VoidCallback onTap;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    final iconColor = AppDesignTokens.iconN1;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        splashColor: AppDesignTokens.primary3,
        highlightColor: AppDesignTokens.primary3,
        child: Ink(
          decoration: BoxDecoration(
            color: selected ? AppDesignTokens.primary2 : Colors.transparent,
            borderRadius: BorderRadius.circular(40),
          ),
          child: Padding(
            padding: padding,
            child: Center(
              child: AppSvgIcon.fromData(
                icon,
                size: 28,
                color: iconColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FabAdd extends StatefulWidget {
  const _FabAdd({
    required this.size,
    required this.icon,
    required this.backgroundColor,
    required this.onTap,
  });

  final double size;
  final AppSvgIconData icon;
  final Color backgroundColor;
  final VoidCallback onTap;

  @override
  State<_FabAdd> createState() => _FabAddState();
}

class _FabAddState extends State<_FabAdd> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.backgroundColor,
          boxShadow: AppDesignTokens.shadowDown(),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            customBorder: const CircleBorder(),
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTapDown: (_) => setState(() => _pressed = true),
            onTapUp: (_) => setState(() => _pressed = false),
            onTapCancel: () => setState(() => _pressed = false),
            onTap: widget.onTap,
            child: Center(
              child: Opacity(
                opacity: _pressed ? 0.5 : 1.0,
                child: AppSvgIcon.fromData(
                  widget.icon,
                  size: 32,
                  color: AppDesignTokens.iconN1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
