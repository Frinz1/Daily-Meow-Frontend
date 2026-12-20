import 'package:daily_meow/app.dart';
import 'package:daily_meow/core/models/domain_models.dart';
import 'package:daily_meow/core/offline/offline_queue_store.dart';
import 'package:daily_meow/shared/widgets/widgets.dart';
import 'package:daily_meow/state/app_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Day-1 starter quests hit Level 2 and unlock Story + Shop hat',
      (tester) async {
    tester.view.physicalSize = const Size(1170, 2532); // 390×844 @3x phone
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          offlineQueueProvider
              .overrideWithValue(InMemoryOfflineQueueStore()),
        ],
        child: DailyMeowApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Daily Meow'), findsOneWidget);
    expect(find.text('Morning Stretch'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Read for 20 Minutes'), 200);
    expect(find.text('Drink Water'), findsOneWidget);
    expect(find.text('Read for 20 Minutes'), findsOneWidget);

    // Complete 3 starter quests -> Day-1 Level 2 guarantee (50 XP, 37 Gold!)
    await tester.scrollUntilVisible(find.text('Morning Stretch'), -200);
    await tester.tap(find.text('Morning Stretch'));
    await tester.pumpAndSettle();
    expect(find.text('A Mossy Beginning'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Drink Water'), 200);
    await tester.tap(find.text('Drink Water'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Read for 20 Minutes'), 200);
    await tester.tap(find.text('Read for 20 Minutes'));
    await tester.pumpAndSettle();

    expect(find.text('Level Up!'), findsOneWidget);
    await tester.tap(find.text('Keep Exploring'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.textContaining('Level 2'), -300);
    expect(find.textContaining('Level 2'), findsOneWidget);
    expect(find.text('37 Gold'), findsOneWidget);

    // Switch to Shop tab and buy Leaf Sprout Pin (30 Gold)
    await tester.tap(find.text('Shop'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('30 G'));
    await tester.pumpAndSettle();
    expect(find.text('Equip'), findsOneWidget);
    expect(find.text('7 G'), findsOneWidget);
  });

  testWidgets('5-slot shell opens Quick-Add sheet and adds a custom quest',
      (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          offlineQueueProvider
              .overrideWithValue(InMemoryOfflineQueueStore()),
        ],
        child: DailyMeowApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.bySemanticsLabel('Add new quest'));
    await tester.pumpAndSettle();
    expect(find.text('New Quest'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Evening Journal');
    await tester.tap(find.text('Add Quest'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Evening Journal'), 200);
    expect(find.text('Evening Journal'), findsOneWidget);
  });

  test('XpLevelInfo matches frozen v2.0 curve milestones exactly', () {
    expect(XpLevelInfo.fromTotalXp(0).level, 1);
    expect(XpLevelInfo.fromTotalXp(49).level, 1);
    expect(XpLevelInfo.fromTotalXp(50).level, 2);
    expect(XpLevelInfo.fromTotalXp(446).level, 5);
    expect(XpLevelInfo.fromTotalXp(2209).level, 10);
    expect(XpLevelInfo.xpToNext(18), 1099);
    expect(XpLevelInfo.xpToNext(19), 1173);
    expect(XpLevelInfo.fromTotalXp(10705).level, 20);
  });

  test('CatAvatarStack resolves BACK cape behind cat_idle and FRONT gear on top',
      () {
    final layers = CatAvatarStack.resolveLayerKeys(
      equippedBySlot: const {
        ItemSlot.neck: 'neck_star_cape',
        ItemSlot.accessory: 'acc_satchel',
        ItemSlot.head: 'head_adv_hat',
      },
      catalog: kStarterShopItems,
    );
    expect(layers, const [
      'overlays/ovr_neck_star_cape.webp',
      'cat/cat_idle.webp',
      'overlays/ovr_acc_satchel.webp',
      'overlays/ovr_head_adv_hat.webp',
    ]);
  });
}
