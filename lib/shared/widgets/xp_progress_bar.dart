import 'package:flutter/material.dart';

import '../../core/models/domain_models.dart';
import '../../core/theme/daily_meow_theme.dart';

/// Reusable gold-gradient XP bar with tabular readout.
class XpProgressBar extends StatelessWidget {
  const XpProgressBar({
    super.key,
    required this.levelInfo,
    required this.totalXp,
  });

  final XpLevelInfo levelInfo;
  final int totalXp;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          label: levelInfo.xpForNext == 0
              ? 'Maximum level reached, $totalXp XP'
              : '${levelInfo.xpInLevel} of ${levelInfo.xpForNext} XP',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(DailyMeowRadii.pill),
            child: Container(
              height: 10,
              decoration: BoxDecoration(
                color: DailyMeowColors.track,
                border: Border.all(color: DailyMeowColors.borderSubtle),
                borderRadius: BorderRadius.circular(DailyMeowRadii.pill),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: levelInfo.progress,
                child: const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        DailyMeowColors.goldDeep,
                        DailyMeowColors.gold,
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Align(
          alignment: Alignment.centerRight,
          child: Text(
            levelInfo.xpForNext == 0
                ? 'MAX LEVEL · $totalXp XP'
                : '${levelInfo.xpInLevel} / ${levelInfo.xpForNext} XP',
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: DailyMeowColors.muted,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ),
      ],
    );
  }
}
