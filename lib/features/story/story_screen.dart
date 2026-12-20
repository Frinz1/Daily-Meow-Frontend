import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';

class StoryScreen extends ConsumerWidget {
  const StoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final story = state.todayStory;
    return Scaffold(
      appBar: AppBar(title: const Text('Adventure Log')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: story == null
            ? const StorybookCard(
                child: Text(
                  'Complete 1 quest today to unlock your cat’s next chapter.',
                ),
              )
            : StorybookCard(
                featured: true,
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CHAPTER ${story.chapterNumber.toString().padLeft(2, '0')} · WHISPERING WOODS',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.7,
                        color: DailyMeowColors.gold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      story.title,
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: 14),
                    Text(
                      story.formattedBody(state.catName),
                      style: const TextStyle(
                        fontSize: 16,
                        height: 1.6,
                        color: DailyMeowColors.text,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: DailyMeowColors.gold,
                        borderRadius:
                            BorderRadius.circular(DailyMeowRadii.pill),
                      ),
                      child: Text(
                        'Discovery reward · +${story.goldBonus} Gold',
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          color: DailyMeowColors.onGold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
