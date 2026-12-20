import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/models/domain_models.dart';
import '../../core/theme/daily_meow_theme.dart';
import '../../state/app_controller.dart';

/// Dead-simple 5-field quest creation sheet (Title, Category, Frequency,
/// Difficulty, Reminder label deferred cleanly to Sprint 2 push hook).
Future<void> showQuickAddQuestSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: DailyMeowColors.elevated,
    barrierColor: DailyMeowColors.scrim,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(DailyMeowRadii.sheet),
      ),
    ),
    builder: (_) => const _QuickAddQuestSheet(),
  );
}

class _QuickAddQuestSheet extends ConsumerStatefulWidget {
  const _QuickAddQuestSheet();

  @override
  ConsumerState<_QuickAddQuestSheet> createState() =>
      _QuickAddQuestSheetState();
}

class _QuickAddQuestSheetState extends ConsumerState<_QuickAddQuestSheet> {
  final _titleController = TextEditingController();
  QuestCategory _category = QuestCategory.health;
  DifficultyTier _difficulty = DifficultyTier.normal;
  RecurrenceType _recurrence = RecurrenceType.daily;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _titleController.text.trim();
    if (text.isEmpty) return;
    ref.read(appControllerProvider.notifier).addQuest(
          title: text,
          category: _category,
          difficulty: _difficulty,
          recurrence: _recurrence,
        );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + bottomInset),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('New Quest', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 14),
            TextField(
              controller: _titleController,
              maxLength: 80,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
              decoration: const InputDecoration(
                labelText: 'Quest title',
                hintText: 'e.g. Walk for 15 minutes',
              ),
            ),
            const SizedBox(height: 12),
            const Text('Category', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: QuestCategory.values
                  .map(
                    (c) => ChoiceChip(
                      label: Text(c.label),
                      selected: _category == c,
                      onSelected: (_) => setState(() => _category = c),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),
            const Text('Difficulty', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: DifficultyTier.values
                  .map(
                    (d) => ChoiceChip(
                      label: Text('${d.label} · +${d.xp} XP'),
                      selected: _difficulty == d,
                      onSelected: (_) => setState(() => _difficulty = d),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),
            const Text('Frequency', style: TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: RecurrenceType.values
                  .map(
                    (r) => ChoiceChip(
                      label: Text(r.label),
                      selected: _recurrence == r,
                      onSelected: (_) => setState(() => _recurrence = r),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _submit,
                child: const Text('Add Quest'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
