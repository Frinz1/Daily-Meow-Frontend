import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';

class JourneyScreen extends ConsumerWidget {
  const JourneyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Journey Map')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: kJourneyRegions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final reg = kJourneyRegions[index];
          final unlocked = state.claimedRegionIds.contains(reg.id);
          final prereqMet = reg.reqRegionId == null ||
              state.claimedRegionIds.contains(reg.reqRegionId);
          final metStats = state.activeDays >= reg.reqActiveDays &&
              state.hardEpicCount >= reg.reqHardEpic;

          return StorybookCard(
            featured: unlocked,
            child: Row(
              children: [
                Icon(
                  unlocked
                      ? LucideIcons.mapPinCheck
                      : (prereqMet && metStats
                          ? LucideIcons.sparkles
                          : LucideIcons.lock),
                  color: unlocked
                      ? DailyMeowColors.success
                      : (prereqMet && metStats
                          ? DailyMeowColors.gold
                          : DailyMeowColors.muted),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        reg.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        reg.requirementLabel,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (reg.goldReward > 0)
                  Text(
                    '+${reg.goldReward} G',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: unlocked
                          ? DailyMeowColors.muted
                          : DailyMeowColors.gold,
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
