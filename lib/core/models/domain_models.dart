import 'package:flutter/material.dart';

import '../theme/daily_meow_theme.dart';

enum DifficultyTier {
  easy('Easy', 10, 2),
  normal('Normal', 20, 5),
  hard('Hard', 35, 10),
  epic('Epic', 75, 20);

  const DifficultyTier(this.label, this.xp, this.gold);
  final String label;
  final int xp;
  final int gold;
}

enum QuestCategory {
  health('Health'),
  knowledge('Knowledge'),
  discipline('Discipline'),
  personal('Personal'),
  special('Special');

  const QuestCategory(this.label);
  final String label;
}

enum RecurrenceType {
  none('Once'),
  daily('Daily'),
  weekdays('Weekdays'),
  customDays('Custom');

  const RecurrenceType(this.label);
  final String label;
}

enum ItemSlot {
  head('Head'),
  neck('Neck'),
  accessory('Accessory');

  const ItemSlot(this.label);
  final String label;
}

enum ItemRarity {
  common('Common', DailyMeowColors.rarityCommon),
  uncommon('Uncommon', DailyMeowColors.rarityUncommon),
  rare('Rare', DailyMeowColors.rarityRare),
  epic('Epic', DailyMeowColors.rarityEpic);

  const ItemRarity(this.label, this.color);
  final String label;
  final Color color;
}

class QuestItem {
  const QuestItem({
    required this.id,
    required this.title,
    required this.category,
    required this.difficulty,
    required this.recurrence,
    this.completedToday = false,
    this.lastCompletionId,
  });

  final String id;
  final String title;
  final QuestCategory category;
  final DifficultyTier difficulty;
  final RecurrenceType recurrence;
  final bool completedToday;
  final String? lastCompletionId;

  QuestItem copyWith({
    bool? completedToday,
    String? lastCompletionId,
    bool clearCompletion = false,
  }) =>
      QuestItem(
        id: id,
        title: title,
        category: category,
        difficulty: difficulty,
        recurrence: recurrence,
        completedToday: completedToday ?? this.completedToday,
        lastCompletionId:
            clearCompletion ? null : (lastCompletionId ?? this.lastCompletionId),
      );
}

class AdventureStory {
  const AdventureStory({
    required this.id,
    required this.chapterNumber,
    required this.regionId,
    required this.title,
    required this.body,
    required this.goldBonus,
  });

  final String id;
  final int chapterNumber;
  final String regionId;
  final String title;
  final String body;
  final int goldBonus;

  String formattedBody(String catName) => body.replaceAll('{cat}', catName);
}

class CosmeticItem {
  const CosmeticItem({
    required this.id,
    required this.name,
    required this.slot,
    required this.rarity,
    required this.priceGold,
    this.backLayer = false,
  });

  final String id;
  final String name;
  final ItemSlot slot;
  final ItemRarity rarity;
  final int priceGold;
  final bool backLayer;
}

class RegionNode {
  const RegionNode({
    required this.id,
    required this.name,
    required this.requirementLabel,
    required this.reqActiveDays,
    required this.reqHardEpic,
    this.reqRegionId,
    this.goldReward = 50,
  });

  final String id;
  final String name;
  final String requirementLabel;
  final int reqActiveDays;
  final int reqHardEpic;
  final String? reqRegionId;
  final int goldReward;
}

class XpLevelInfo {
  const XpLevelInfo({
    required this.level,
    required this.rankTitle,
    required this.xpInLevel,
    required this.xpForNext,
  });

  final int level;
  final String rankTitle;
  final int xpInLevel;
  final int xpForNext;

  double get progress => xpForNext == 0 ? 1.0 : (xpInLevel / xpForNext).clamp(0, 1);

  static const _xpToNextTable = <int>[
    50, 85, 130, 181, 235, 291, 351, 412, 474, 539,
    605, 672, 740, 810, 881, 952, 1025, 1099, 1173, 0,
  ];

  static int xpToNext(int level) {
    if (level < 1) return _xpToNextTable.first;
    if (level >= _xpToNextTable.length) return 0;
    return _xpToNextTable[level - 1];
  }

  static String rankForLevel(int level) {
    if (level >= 20) return 'Legend of Meow';
    if (level >= 15) return 'Starward Scout';
    if (level >= 10) return 'Trailblazer';
    if (level >= 5) return 'Pathfinder';
    if (level >= 2) return 'Little Explorer';
    return 'Whisker Novice';
  }

  static XpLevelInfo fromTotalXp(int totalXp) {
    var level = 1;
    var remaining = totalXp;
    while (level < 20) {
      final need = xpToNext(level);
      if (remaining < need) {
        return XpLevelInfo(
          level: level,
          rankTitle: rankForLevel(level),
          xpInLevel: remaining,
          xpForNext: need,
        );
      }
      remaining -= need;
      level++;
    }
    return const XpLevelInfo(
      level: 20,
      rankTitle: 'Legend of Meow',
      xpInLevel: 0,
      xpForNext: 0,
    );
  }
}

class CompletionFeedback {
  const CompletionFeedback({
    required this.completionId,
    required this.questTitle,
    required this.xpEarned,
    required this.goldEarned,
    required this.bonusGold,
    required this.leveledUp,
    required this.unlockedStory,
  });

  final String completionId;
  final String questTitle;
  final int xpEarned;
  final int goldEarned;
  final int bonusGold;
  final bool leveledUp;
  final bool unlockedStory;
}

class DailyMeowState {
  const DailyMeowState({
    required this.catName,
    required this.totalXp,
    required this.gold,
    required this.activeDays,
    required this.hardEpicCount,
    required this.pauseMode,
    required this.sfxEnabled,
    required this.hapticsEnabled,
    required this.reducedMotion,
    required this.currentRegionId,
    required this.quests,
    required this.ownedItemIds,
    required this.equippedBySlot,
    required this.claimedRegionIds,
    required this.todayStory,
    required this.queuedSyncCount,
    required this.usingDemoMode,
    this.allClearAwardedToday = false,
  });

  final String catName;
  final int totalXp;
  final int gold;
  final int activeDays;
  final int hardEpicCount;
  final bool pauseMode;
  final bool sfxEnabled;
  final bool hapticsEnabled;
  final bool reducedMotion;
  final String currentRegionId;
  final List<QuestItem> quests;
  final Set<String> ownedItemIds;
  final Map<ItemSlot, String> equippedBySlot;
  final Set<String> claimedRegionIds;
  final AdventureStory? todayStory;
  final int queuedSyncCount;
  final bool usingDemoMode;
  final bool allClearAwardedToday;

  XpLevelInfo get levelInfo => XpLevelInfo.fromTotalXp(totalXp);

  int get completedTodayCount => quests.where((q) => q.completedToday).length;

  DailyMeowState copyWith({
    String? catName,
    int? totalXp,
    int? gold,
    int? activeDays,
    int? hardEpicCount,
    bool? pauseMode,
    bool? sfxEnabled,
    bool? hapticsEnabled,
    bool? reducedMotion,
    String? currentRegionId,
    List<QuestItem>? quests,
    Set<String>? ownedItemIds,
    Map<ItemSlot, String>? equippedBySlot,
    Set<String>? claimedRegionIds,
    AdventureStory? todayStory,
    bool clearStory = false,
    int? queuedSyncCount,
    bool? usingDemoMode,
    bool? allClearAwardedToday,
  }) =>
      DailyMeowState(
        catName: catName ?? this.catName,
        totalXp: totalXp ?? this.totalXp,
        gold: gold ?? this.gold,
        activeDays: activeDays ?? this.activeDays,
        hardEpicCount: hardEpicCount ?? this.hardEpicCount,
        pauseMode: pauseMode ?? this.pauseMode,
        sfxEnabled: sfxEnabled ?? this.sfxEnabled,
        hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
        reducedMotion: reducedMotion ?? this.reducedMotion,
        currentRegionId: currentRegionId ?? this.currentRegionId,
        quests: quests ?? this.quests,
        ownedItemIds: ownedItemIds ?? this.ownedItemIds,
        equippedBySlot: equippedBySlot ?? this.equippedBySlot,
        claimedRegionIds: claimedRegionIds ?? this.claimedRegionIds,
        todayStory: clearStory ? null : (todayStory ?? this.todayStory),
        queuedSyncCount: queuedSyncCount ?? this.queuedSyncCount,
        usingDemoMode: usingDemoMode ?? this.usingDemoMode,
        allClearAwardedToday: allClearAwardedToday ?? this.allClearAwardedToday,
      );
}
