import 'package:flutter/material.dart';

import '../../core/theme/daily_meow_theme.dart';

/// Reusable Midnight Storybook card with subtle border & 1px specular sheen.
class StorybookCard extends StatelessWidget {
  const StorybookCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.featured = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final bool featured;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor =
        featured ? DailyMeowColors.borderGold : DailyMeowColors.borderSubtle;
    final body = Container(
      decoration: BoxDecoration(
        color: DailyMeowColors.surface,
        borderRadius: BorderRadius.circular(DailyMeowRadii.card),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: featured
                ? const Color(0x26F2C56B)
                : const Color(0x55000000),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(DailyMeowRadii.card),
        child: Stack(
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      featured
                          ? DailyMeowColors.borderGold
                          : DailyMeowColors.specularTop,
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Padding(padding: padding, child: child),
          ],
        ),
      ),
    );

    if (onTap == null) return body;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(DailyMeowRadii.card),
        onTap: onTap,
        child: body,
      ),
    );
  }
}
