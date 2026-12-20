import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/models/domain_models.dart';

/// Shared category-to-vector-icon mapping (used across Home & Quest Board).
IconData categoryIcon(QuestCategory category) => switch (category) {
      QuestCategory.health => LucideIcons.heartPulse,
      QuestCategory.knowledge => LucideIcons.bookOpen,
      QuestCategory.discipline => LucideIcons.compass,
      QuestCategory.personal => LucideIcons.feather,
      QuestCategory.special => LucideIcons.sparkles,
    };
