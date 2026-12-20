import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/daily_meow_theme.dart';
import '../quests/quick_add_sheet.dart';

/// 5-slot bottom navigation shell: Home · Quests · [+] · Shop · Hero.
class DailyMeowShell extends StatelessWidget {
  const DailyMeowShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final active = navigationShell.currentIndex;
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: DailyMeowColors.navBg,
          border: Border(top: BorderSide(color: DailyMeowColors.borderSubtle)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 68,
            child: Row(
              children: [
                _NavButton(
                  label: 'Home',
                  icon: LucideIcons.home,
                  selected: active == 0,
                  onTap: () => _goBranch(0),
                ),
                _NavButton(
                  label: 'Quests',
                  icon: LucideIcons.listChecks,
                  selected: active == 1,
                  onTap: () => _goBranch(1),
                ),
                Expanded(
                  child: Center(
                    child: Semantics(
                      button: true,
                      label: 'Add new quest',
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: () => showQuickAddQuestSheet(context),
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: DailyMeowColors.primary,
                            border: Border.all(
                              color: DailyMeowColors.borderGold,
                              width: 1.5,
                            ),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x448B42D6),
                                blurRadius: 14,
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(
                            LucideIcons.plus,
                            color: DailyMeowColors.white,
                            size: 26,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                _NavButton(
                  label: 'Shop',
                  icon: LucideIcons.shoppingBag,
                  selected: active == 2,
                  onTap: () => _goBranch(2),
                ),
                _NavButton(
                  label: 'Hero',
                  icon: LucideIcons.userRound,
                  selected: active == 3,
                  onTap: () => _goBranch(3),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected
        ? DailyMeowColors.primaryTextOnDark
        : DailyMeowColors.muted;
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 68,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: selected
                      ? DailyMeowColors.elevated
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(DailyMeowRadii.pill),
                ),
                child: Icon(icon, size: 22, color: fg),
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                  color: fg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
