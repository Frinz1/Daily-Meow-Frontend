import 'package:flutter/material.dart';

import '../../core/theme/daily_meow_theme.dart';

/// Compact pill with icon + tabular-numeral label for currencies/counters.
class StatPill extends StatelessWidget {
  const StatPill({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.filled = false,
    this.foregroundOverride,
  });

  final IconData icon;
  final String label;
  final Color color;
  final bool filled;
  final Color? foregroundOverride;

  @override
  Widget build(BuildContext context) {
    final fg = foregroundOverride ?? (filled ? DailyMeowColors.onGold : color);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? color : DailyMeowColors.track,
        borderRadius: BorderRadius.circular(DailyMeowRadii.pill),
        border: filled
            ? null
            : Border.all(color: DailyMeowColors.borderSubtle),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w800,
              color: fg,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}
