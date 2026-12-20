import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/theme/daily_meow_theme.dart';
import '../../shared/widgets/widgets.dart';
import '../../state/app_controller.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appControllerProvider);
    final controller = ref.read(appControllerProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          StorybookCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Pause Mode (Rest Days)'),
                  subtitle: const Text('Pause quests with zero guilt or penalties'),
                  value: state.pauseMode,
                  onChanged: (v) => controller.updatePreferences(pauseMode: v),
                ),
                SwitchListTile(
                  title: const Text('Sound Effects'),
                  value: state.sfxEnabled,
                  onChanged: (v) => controller.updatePreferences(sfxEnabled: v),
                ),
                SwitchListTile(
                  title: const Text('Haptics'),
                  value: state.hapticsEnabled,
                  onChanged: (v) =>
                      controller.updatePreferences(hapticsEnabled: v),
                ),
                SwitchListTile(
                  title: const Text('Reduced Motion'),
                  value: state.reducedMotion,
                  onChanged: (v) =>
                      controller.updatePreferences(reducedMotion: v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const StorybookCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Account & Privacy',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 6),
                Text(
                  'Day reset defaults to 4:00 AM in your local IANA timezone. '
                  'Permanent in-app account deletion connects to the Supabase '
                  'delete-account Edge Function in Sprint 2.',
                  style: TextStyle(color: DailyMeowColors.muted, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
