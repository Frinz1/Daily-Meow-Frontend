import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/models/domain_models.dart';

/// Color-blind-safe rarity label paired with a distinct geometric icon shape.
class RarityBadge extends StatelessWidget {
  const RarityBadge({super.key, required this.rarity});

  final ItemRarity rarity;

  IconData _shape(ItemRarity r) => switch (r) {
        ItemRarity.common => LucideIcons.circle,
        ItemRarity.uncommon => LucideIcons.diamond,
        ItemRarity.rare => LucideIcons.star,
        ItemRarity.epic => LucideIcons.crown,
      };

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(_shape(rarity), size: 13, color: rarity.color),
        const SizedBox(width: 4),
        Text(
          rarity.label.toUpperCase(),
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.5,
            color: rarity.color,
          ),
        ),
      ],
    );
  }
}
