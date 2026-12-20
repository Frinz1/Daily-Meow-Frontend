import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../core/config/app_env.dart';
import '../core/models/domain_models.dart';
import '../core/offline/offline_queue_store.dart';

const _uuid = Uuid();

/// Catalog constants mirroring `supabase/seed.sql` (Sprint 2 syncs live from PostgREST).
const kStarterShopItems = <CosmeticItem>[
  CosmeticItem(
    id: 'head_sprout',
    name: 'Leaf Sprout Pin',
    slot: ItemSlot.head,
    rarity: ItemRarity.common,
    priceGold: 30,
  ),
  CosmeticItem(
    id: 'neck_scout_scarf',
    name: 'Scout Scarf',
    slot: ItemSlot.neck,
    rarity: ItemRarity.common,
    priceGold: 60,
  ),
  CosmeticItem(
    id: 'acc_satchel',
    name: 'Leather Satchel',
    slot: ItemSlot.accessory,
    rarity: ItemRarity.uncommon,
    priceGold: 100,
  ),
  CosmeticItem(
    id: 'head_adv_hat',
    name: 'Adventurer Hat',
    slot: ItemSlot.head,
    rarity: ItemRarity.rare,
    priceGold: 160,
  ),
  CosmeticItem(
    id: 'acc_lantern',
    name: 'Lantern Charm',
    slot: ItemSlot.accessory,
    rarity: ItemRarity.rare,
    priceGold: 220,
  ),
  CosmeticItem(
    id: 'neck_star_cape',
    name: 'Starlight Cape',
    slot: ItemSlot.neck,
    rarity: ItemRarity.epic,
    priceGold: 320,
    backLayer: true,
  ),
];

const kJourneyRegions = <RegionNode>[
  RegionNode(
    id: 'whispering_woods',
    name: 'Whispering Woods',
    requirementLabel: 'Starter region',
    reqActiveDays: 0,
    reqHardEpic: 0,
    goldReward: 0,
  ),
  RegionNode(
    id: 'crystal_highlands',
    name: 'Crystal Highlands',
    requirementLabel: '7 active days',
    reqActiveDays: 7,
    reqHardEpic: 0,
    reqRegionId: 'whispering_woods',
  ),
  RegionNode(
    id: 'sunstone_desert',
    name: 'Sunstone Desert',
    requirementLabel: 'Highlands + 5 Hard/Epic quests',
    reqActiveDays: 7,
    reqHardEpic: 5,
    reqRegionId: 'crystal_highlands',
  ),
  RegionNode(
    id: 'emberfall',
    name: 'Emberfall',
    requirementLabel: 'Sunstone + 30 active days',
    reqActiveDays: 30,
    reqHardEpic: 5,
    reqRegionId: 'sunstone_desert',
  ),
  RegionNode(
    id: 'celestial_kingdom',
    name: 'Celestial Kingdom',
    requirementLabel: 'Emberfall + 60 active days + 15 Hard/Epic',
    reqActiveDays: 60,
    reqHardEpic: 15,
    reqRegionId: 'emberfall',
  ),
];

const _openingStory = AdventureStory(
  id: 'ww_01_mossy_compass',
  chapterNumber: 1,
  regionId: 'whispering_woods',
  title: 'A Mossy Beginning',
  body:
      'Beside a quiet creek in Whispering Woods, {cat} brushes moss off an old brass compass that hums softly when held northward. No map came with it, yet the needle seems certain today is a good day to start.',
  goldBonus: 5,
);

final offlineQueueProvider = Provider<OfflineQueueStore>(
  (ref) => SqfliteOfflineQueueStore(),
);

final appControllerProvider =
    NotifierProvider<DailyMeowController, DailyMeowState>(
  DailyMeowController.new,
);

/// Sprint 1 controller implementing the exact Frozen v2.0 XP + Gold economy
/// and Idempotency-Key offline queue seam. Sprint 2 plugs `Supabase.rpc(...)`
/// directly into these methods while keeping every widget unchanged.
class DailyMeowController extends Notifier<DailyMeowState> {
  final Set<int> _awardedLevelBonuses = {};
  final Set<String> _reversedCompletionIds = {};

  @override
  DailyMeowState build() {
    return DailyMeowState(
      catName: 'Milo',
      totalXp: 0,
      gold: 0,
      activeDays: 0,
      hardEpicCount: 0,
      pauseMode: false,
      sfxEnabled: true,
      hapticsEnabled: true,
      reducedMotion: false,
      currentRegionId: 'whispering_woods',
      quests: const [
        QuestItem(
          id: 'starter_stretch',
          title: 'Morning Stretch',
          category: QuestCategory.health,
          difficulty: DifficultyTier.normal,
          recurrence: RecurrenceType.daily,
        ),
        QuestItem(
          id: 'starter_water',
          title: 'Drink Water',
          category: QuestCategory.health,
          difficulty: DifficultyTier.easy,
          recurrence: RecurrenceType.daily,
        ),
        QuestItem(
          id: 'starter_read',
          title: 'Read for 20 Minutes',
          category: QuestCategory.knowledge,
          difficulty: DifficultyTier.normal,
          recurrence: RecurrenceType.daily,
        ),
      ],
      ownedItemIds: const {},
      equippedBySlot: const {},
      claimedRegionIds: const {'whispering_woods'},
      todayStory: null,
      queuedSyncCount: 0,
      usingDemoMode: !AppEnv.isSupabaseConfigured,
    );
  }

  void addQuest({
    required String title,
    required QuestCategory category,
    required DifficultyTier difficulty,
    required RecurrenceType recurrence,
  }) {
    final trimmed = title.trim();
    if (trimmed.isEmpty) return;
    final quest = QuestItem(
      id: _uuid.v4(),
      title: trimmed,
      category: category,
      difficulty: difficulty,
      recurrence: recurrence,
    );
    state = state.copyWith(quests: [...state.quests, quest]);
  }

  CompletionFeedback? completeQuest(String questId) {
    final idx = state.quests.indexWhere((q) => q.id == questId);
    if (idx == -1) return null;
    final quest = state.quests[idx];
    if (quest.completedToday) return null;

    final completionId = _uuid.v4();
    final oldLevel = state.levelInfo.level;
    final completedBefore = state.completedTodayCount;
    final grantReward = completedBefore < 10;
    final xpEarned = grantReward ? quest.difficulty.xp : 0;
    final goldEarned = grantReward ? quest.difficulty.gold : 0;

    final newTotalXp = state.totalXp + xpEarned;
    final newLevel = XpLevelInfo.fromTotalXp(newTotalXp).level;
    var bonusGold = 0;

    // Level-Up bonus (+15G per level, once per level)
    for (var l = oldLevel + 1; l <= newLevel; l++) {
      if (_awardedLevelBonuses.add(l)) bonusGold += 15;
    }

    // Daily Adventure Log unlock (+5G on 1st completion today)
    var unlockedStory = false;
    var story = state.todayStory;
    if (story == null) {
      story = _openingStory;
      bonusGold += story.goldBonus;
      unlockedStory = true;
    }

    // Daily All-Clear (+5G once/day at 3 quests completed)
    var allClearAwarded = state.allClearAwardedToday;
    if (!allClearAwarded && completedBefore + 1 >= 3) {
      bonusGold += 5;
      allClearAwarded = true;
    }

    final updated = [...state.quests];
    updated[idx] = quest.copyWith(
      completedToday: true,
      lastCompletionId: completionId,
    );

    final newActiveDays = state.activeDays == 0 ? 1 : state.activeDays;
    final newHardEpic = state.hardEpicCount +
        (quest.difficulty == DifficultyTier.hard ||
                quest.difficulty == DifficultyTier.epic
            ? 1
            : 0);

    state = state.copyWith(
      quests: updated,
      totalXp: newTotalXp,
      gold: state.gold + goldEarned + bonusGold,
      activeDays: newActiveDays,
      hardEpicCount: newHardEpic,
      todayStory: story,
      allClearAwardedToday: allClearAwarded,
    );

    _enqueueSyncBestEffort(
      idempotencyKey: completionId,
      action: 'complete_quest',
      payload: {'quest_id': questId, 'completion_id': completionId},
    );

    return CompletionFeedback(
      completionId: completionId,
      questTitle: quest.title,
      xpEarned: xpEarned,
      goldEarned: goldEarned,
      bonusGold: bonusGold,
      leveledUp: newLevel > oldLevel,
      unlockedStory: unlockedStory,
    );
  }

  /// Reverses a quest's own XP & Gold delta. Returns false if Gold was spent.
  bool undoQuestCompletion(String questId, String completionId) {
    if (_reversedCompletionIds.contains(completionId)) return false;
    final idx = state.quests.indexWhere((q) => q.id == questId);
    if (idx == -1) return false;
    final quest = state.quests[idx];
    if (!quest.completedToday || quest.lastCompletionId != completionId) {
      return false;
    }
    if (state.gold < quest.difficulty.gold) return false;

    _reversedCompletionIds.add(completionId);
    final updated = [...state.quests];
    updated[idx] = quest.copyWith(completedToday: false, clearCompletion: true);

    final remainingToday = updated.where((q) => q.completedToday).length;
    final newActiveDays =
        (remainingToday == 0 && state.activeDays == 1) ? 0 : state.activeDays;
    final newHardEpic = (quest.difficulty == DifficultyTier.hard ||
            quest.difficulty == DifficultyTier.epic)
        ? (state.hardEpicCount - 1).clamp(0, 999999)
        : state.hardEpicCount;

    state = state.copyWith(
      quests: updated,
      totalXp: (state.totalXp - quest.difficulty.xp).clamp(0, 99999999),
      gold: state.gold - quest.difficulty.gold,
      activeDays: newActiveDays,
      hardEpicCount: newHardEpic,
    );

    _enqueueSyncBestEffort(
      idempotencyKey: _uuid.v4(),
      action: 'undo_quest_completion',
      payload: {'completion_id': completionId},
    );
    return true;
  }

  bool buyItem(CosmeticItem item) {
    if (state.ownedItemIds.contains(item.id)) return true;
    if (state.gold < item.priceGold) return false;
    state = state.copyWith(
      gold: state.gold - item.priceGold,
      ownedItemIds: {...state.ownedItemIds, item.id},
    );
    return true;
  }

  void toggleEquip(CosmeticItem item) {
    if (!state.ownedItemIds.contains(item.id)) return;
    final map = Map<ItemSlot, String>.from(state.equippedBySlot);
    if (map[item.slot] == item.id) {
      map.remove(item.slot);
    } else {
      map[item.slot] = item.id;
    }
    state = state.copyWith(equippedBySlot: map);
  }

  void updatePreferences({
    bool? pauseMode,
    bool? sfxEnabled,
    bool? hapticsEnabled,
    bool? reducedMotion,
  }) {
    state = state.copyWith(
      pauseMode: pauseMode,
      sfxEnabled: sfxEnabled,
      hapticsEnabled: hapticsEnabled,
      reducedMotion: reducedMotion,
    );
  }

  void _enqueueSyncBestEffort({
    required String idempotencyKey,
    required String action,
    required Map<String, dynamic> payload,
  }) {
    if (!AppEnv.isSupabaseConfigured) return;
    ref.read(offlineQueueProvider).enqueue(
          OfflineQueueItem(
            idempotencyKey: idempotencyKey,
            action: action,
            payloadJson: jsonEncode(payload),
            createdAtIso: DateTime.now().toUtc().toIso8601String(),
          ),
        );
    state = state.copyWith(queuedSyncCount: state.queuedSyncCount + 1);
  }
}
