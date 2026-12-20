import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/models/domain_models.dart';
import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';
import 'quick_add_sheet.dart';

class QuestsScreen extends ConsumerStatefulWidget {
  const QuestsScreen({super.key});

  @override
  ConsumerState<QuestsScreen> createState() => _QuestsScreenState();
}

class _QuestsScreenState extends ConsumerState<QuestsScreen> {
  QuestCategory? _filter;

  @override
  Widget build(BuildContext context) {
    final quests = ref.watch(appControllerProvider).quests;
    final visible = _filter == null
        ? quests
        : quests.where((q) => q.category == _filter).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quest Board'),
        actions: [
          IconButton(
            tooltip: 'Add quest',
            onPressed: () => showQuickAddQuestSheet(context),
            icon: const Icon(LucideIcons.plus),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All'),
                  selected: _filter == null,
                  onSelected: (_) => setState(() => _filter = null),
                ),
                const SizedBox(width: 8),
                ...QuestCategory.values.map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(c.label),
                      selected: _filter == c,
                      onSelected: (_) => setState(() => _filter = c),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          if (visible.isEmpty)
            const StorybookCard(
              child: Text('No quests in this category yet. Tap + to add one!'),
            )
          else
            ...visible.map(
              (q) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: StorybookCard(
                  child: Row(
                    children: [
                      Icon(
                        categoryIcon(q.category),
                        color: DailyMeowColors.secondaryTextOnDark,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              q.title,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              '${q.category.label} · ${q.difficulty.label} · ${q.recurrence.label}',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '+${q.difficulty.gold} G',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: DailyMeowColors.gold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
