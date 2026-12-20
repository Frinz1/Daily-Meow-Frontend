import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/models/domain_models.dart';
import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';

class HeroScreen extends ConsumerWidget {
  const HeroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final lv = state.levelInfo;

    return Scaffold(
      appBar: AppBar(title: const Text('Adventurer')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StorybookCard(
            featured: true,
            child: Column(
              children: [
                CatAvatarStack(
                  equippedBySlot: state.equippedBySlot,
                  catalog: kStarterShopItems,
                  catName: state.catName,
                  size: 92,
                ),
                const SizedBox(height: 12),
                Text(
                  state.catName,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  'Level ${lv.level} · ${lv.rankTitle}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  children: ItemSlot.values.map((slot) {
                    final id = state.equippedBySlot[slot];
                    final name = id == null
                        ? 'Empty'
                        : kStarterShopItems
                            .firstWhere((e) => e.id == id)
                            .name;
                    return Chip(
                      label: Text('${slot.label}: $name'),
                      backgroundColor: DailyMeowColors.track,
                      side: const BorderSide(
                        color: DailyMeowColors.borderSubtle,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          StorybookCard(
            onTap: () => context.push('/journey'),
            child: Row(
              children: [
                const Icon(LucideIcons.map, color: DailyMeowColors.gold),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Journey Map',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Explore 5 milestone-based regions',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const Icon(
                  LucideIcons.chevronRight,
                  color: DailyMeowColors.muted,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          StorybookCard(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _MiniStat(label: 'Active Days', value: '${state.activeDays}'),
                _MiniStat(
                  label: 'Hard / Epic',
                  value: '${state.hardEpicCount}',
                ),
                _MiniStat(
                  label: 'Cosmetics',
                  value: '${state.ownedItemIds.length}/6',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: DailyMeowColors.gold,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
