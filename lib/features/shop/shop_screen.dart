import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final controller = ref.read(appControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Treasury'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: StatPill(
                icon: LucideIcons.coins,
                label: '${state.gold} G',
                color: DailyMeowColors.gold,
                filled: true,
              ),
            ),
          ),
        ],
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemCount: kStarterShopItems.length,
        itemBuilder: (context, index) {
          final item = kStarterShopItems[index];
          final owned = state.ownedItemIds.contains(item.id);
          final equipped = state.equippedBySlot[item.slot] == item.id;
          final canAfford = state.gold >= item.priceGold;

          return StorybookCard(
            featured: equipped,
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RarityBadge(rarity: item.rarity),
                const SizedBox(height: 10),
                Expanded(
                  child: Center(
                    child: Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: DailyMeowColors.track,
                        borderRadius:
                            BorderRadius.circular(DailyMeowRadii.control),
                        border: Border.all(color: DailyMeowColors.borderSubtle),
                      ),
                      child: Icon(
                        LucideIcons.sparkles,
                        color: item.rarity.color,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                Text(
                  item.slot.label,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: owned
                      ? OutlinedButton(
                          onPressed: () => controller.toggleEquip(item),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: equipped
                                ? DailyMeowColors.success
                                : DailyMeowColors.primaryTextOnDark,
                            side: BorderSide(
                              color: equipped
                                  ? DailyMeowColors.success
                                  : DailyMeowColors.borderStrong,
                            ),
                          ),
                          child: Text(equipped ? 'Equipped' : 'Equip'),
                        )
                      : ElevatedButton(
                          onPressed: canAfford
                              ? () => controller.buyItem(item)
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: DailyMeowColors.gold,
                            foregroundColor: DailyMeowColors.onGold,
                            disabledBackgroundColor: DailyMeowColors.elevated,
                            disabledForegroundColor: DailyMeowColors.muted,
                            minimumSize: const Size(0, 40),
                          ),
                          child: Text(
                            '${item.priceGold} G',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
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
