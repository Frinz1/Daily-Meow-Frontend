import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/models/domain_models.dart';
import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final controller = ref.read(appControllerProvider.notifier);
    final lv = state.levelInfo;
    final theme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daily Meow'),
        actions: [
          IconButton(
            tooltip: 'Alerts',
            onPressed: () => context.push('/notifications'),
            icon: const Icon(LucideIcons.bell),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.push('/settings'),
            icon: const Icon(LucideIcons.settings),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          if (state.usingDemoMode)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: DailyMeowColors.elevated,
                  borderRadius: BorderRadius.circular(DailyMeowRadii.control),
                  border: Border.all(
                    color: DailyMeowColors.warning.withValues(alpha: 0.45),
                  ),
                ),
                child: const Row(
                  children: [
                    Icon(
                      LucideIcons.wifiOff,
                      size: 16,
                      color: DailyMeowColors.warning,
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Local preview mode — connect env/dev.json when Supabase dev is ready.',
                        style: TextStyle(
                          fontSize: 12,
                          color: DailyMeowColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (state.pauseMode)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: StorybookCard(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    const Icon(
                      LucideIcons.moonStar,
                      color: DailyMeowColors.secondaryTextOnDark,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Resting today — ${state.catName} will wait warmly for you.',
                        style: theme.bodySmall?.copyWith(
                          color: DailyMeowColors.text,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Text('Ready, ${state.catName}?', style: theme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'Your little adventures make a bigger journey.',
            style: theme.bodySmall,
          ),
          const SizedBox(height: 16),
          StorybookCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CatAvatarStack(
                      equippedBySlot: state.equippedBySlot,
                      catalog: kStarterShopItems,
                      catName: state.catName,
                      size: 60,
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Level ${lv.level} · ${lv.rankTitle}',
                            style: theme.titleMedium,
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              StatPill(
                                icon: LucideIcons.coins,
                                label: '${state.gold} Gold',
                                color: DailyMeowColors.gold,
                              ),
                              StatPill(
                                icon: LucideIcons.flame,
                                label: '${state.activeDays} Active d',
                                color: DailyMeowColors.secondaryTextOnDark,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                XpProgressBar(levelInfo: lv, totalXp: state.totalXp),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _StoryBannerCard(
            catName: state.catName,
            story: state.todayStory,
            onTap: state.todayStory == null ? null : () => context.push('/story'),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Text("Today's Quests", style: theme.titleLarge),
              const Spacer(),
              Text(
                '${state.completedTodayCount}/${state.quests.length}',
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: DailyMeowColors.muted,
                  fontFeatures: [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ...state.quests.map(
            (q) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _QuestTile(
                quest: q,
                onToggle: () {
                  if (q.completedToday) return;
                  if (state.hapticsEnabled) HapticFeedback.lightImpact();
                  final fb = controller.completeQuest(q.id);
                  if (fb == null) return;
                  final totalGold = fb.goldEarned + fb.bonusGold;
                  final messenger = ScaffoldMessenger.of(context);
                  messenger.hideCurrentSnackBar();
                  messenger.showSnackBar(
                    SnackBar(
                      duration: const Duration(seconds: 5),
                      content: Text(
                        '${fb.questTitle} · +${fb.xpEarned} XP · +$totalGold Gold'
                        '${fb.unlockedStory ? " · Chapter 01 unlocked!" : ""}',
                      ),
                      action: SnackBarAction(
                        label: 'UNDO',
                        onPressed: () {
                          final ok = controller.undoQuestCompletion(
                            q.id,
                            fb.completionId,
                          );
                          if (!ok && context.mounted) {
                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text(
                                  'Cannot undo after spending that Gold.',
                                ),
                              ),
                            );
                          }
                        },
                      ),
                    ),
                  );
                  if (fb.leveledUp && context.mounted) {
                    _showLevelUpDialog(context, state.catName, controller);
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showLevelUpDialog(
    BuildContext context,
    String catName,
    DailyMeowController controller,
  ) {
    showDialog<void>(
      context: context,
      barrierColor: DailyMeowColors.scrim,
      builder: (ctx) => AlertDialog(
        backgroundColor: DailyMeowColors.elevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DailyMeowRadii.sheet),
          side: const BorderSide(color: DailyMeowColors.borderGold),
        ),
        title: const Row(
          children: [
            Icon(LucideIcons.sparkles, color: DailyMeowColors.gold),
            SizedBox(width: 8),
            Text('Level Up!'),
          ],
        ),
        content: Text(
          '$catName reached a new adventurer rank and earned +15 bonus Gold!',
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Keep Exploring'),
          ),
        ],
      ),
    );
  }
}

class _StoryBannerCard extends StatelessWidget {
  const _StoryBannerCard({
    required this.catName,
    required this.story,
    this.onTap,
  });

  final String catName;
  final AdventureStory? story;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final s = story;
    return StorybookCard(
      featured: s != null,
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: DailyMeowColors.elevated,
              borderRadius: BorderRadius.circular(DailyMeowRadii.control),
            ),
            child: Icon(
              s != null ? LucideIcons.bookMarked : LucideIcons.moon,
              color: s != null ? DailyMeowColors.gold : DailyMeowColors.muted,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: s == null
                ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'DAILY ADVENTURE LOG',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                          color: DailyMeowColors.muted,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Complete 1 quest to unlock today’s chapter (+5 Gold).',
                        style: TextStyle(
                          fontSize: 14,
                          color: DailyMeowColors.text,
                        ),
                      ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'CHAPTER ${s.chapterNumber.toString().padLeft(2, '0')}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                              color: DailyMeowColors.gold,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: DailyMeowColors.gold,
                              borderRadius:
                                  BorderRadius.circular(DailyMeowRadii.tag),
                            ),
                            child: Text(
                              '+${s.goldBonus} G',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: DailyMeowColors.onGold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        s.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        s.formattedBody(catName),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _QuestTile extends StatelessWidget {
  const _QuestTile({required this.quest, required this.onToggle});

  final QuestItem quest;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final done = quest.completedToday;
    return Opacity(
      opacity: done ? 0.65 : 1.0,
      child: StorybookCard(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        onTap: done ? null : onToggle,
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: DailyMeowColors.elevated,
                borderRadius: BorderRadius.circular(DailyMeowRadii.control),
              ),
              child: Icon(
                categoryIcon(quest.category),
                size: 20,
                color: done
                    ? DailyMeowColors.success
                    : DailyMeowColors.secondaryTextOnDark,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    quest.title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: DailyMeowColors.text,
                      decoration: done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '+${quest.difficulty.xp} XP · +${quest.difficulty.gold} G · ${quest.recurrence.label}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: DailyMeowColors.muted,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
            Semantics(
              button: true,
              checked: done,
              label: 'Complete ${quest.title}',
              child: SizedBox(
                width: 48,
                height: 48,
                child: Center(
                  child: Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: done ? DailyMeowColors.success : Colors.transparent,
                      borderRadius: BorderRadius.circular(DailyMeowRadii.tag),
                      border: Border.all(
                        color: done
                            ? DailyMeowColors.success
                            : DailyMeowColors.borderStrong,
                        width: 1.8,
                      ),
                    ),
                    child: done
                        ? const Icon(
                            LucideIcons.check,
                            size: 16,
                            color: DailyMeowColors.onSuccess,
                          )
                        : null,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
