import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/config/app_env.dart';
import '../../core/models/domain_models.dart';
import '../../core/theme/daily_meow_theme.dart';

/// Layered cat hero portrait matching ASSET_ART_BIBLE.md z-order:
///   Layer 0 (back):  NECK backLayer (e.g. Starlight Cape)
///   Layer 1 (base):  cat_idle (or pose WebP from Cloudflare R2)
///   Layer 2 (front): NECK front (e.g. Scout Scarf)
///   Layer 3 (front): ACCESSORY (e.g. Satchel / Lantern)
///   Layer 4 (top):   HEAD (e.g. Sprout Pin / Adventurer Hat)
///
/// Automatically shows clean Lucide vector fallback when CDN URL isn't set yet.
class CatAvatarStack extends StatelessWidget {
  const CatAvatarStack({
    super.key,
    required this.equippedBySlot,
    required this.catalog,
    required this.catName,
    this.size = 64,
    this.pose = 'cat_idle',
  });

  final Map<ItemSlot, String> equippedBySlot;
  final List<CosmeticItem> catalog;
  final String catName;
  final double size;
  final String pose;

  /// Deterministic z-order list exposed for unit testing & predictability.
  static List<String> resolveLayerKeys({
    required Map<ItemSlot, String> equippedBySlot,
    required List<CosmeticItem> catalog,
    String pose = 'cat_idle',
  }) {
    final back = <String>[];
    final front = <String>[];
    final byId = {for (final c in catalog) c.id: c};

    for (final slot in const [
      ItemSlot.neck,
      ItemSlot.accessory,
      ItemSlot.head,
    ]) {
      final itemId = equippedBySlot[slot];
      if (itemId == null) continue;
      final item = byId[itemId];
      final key = 'overlays/ovr_$itemId.webp';
      if (item != null && item.backLayer) {
        back.add(key);
      } else {
        front.add(key);
      }
    }

    return [...back, 'cat/$pose.webp', ...front];
  }

  @override
  Widget build(BuildContext context) {
    final hasCdn = AppEnv.cdnBaseUrl.startsWith('https://') &&
        !AppEnv.cdnBaseUrl.contains('yourdomain.com');
    final layerKeys = resolveLayerKeys(
      equippedBySlot: equippedBySlot,
      catalog: catalog,
      pose: pose,
    );

    return Semantics(
      image: true,
      label: '$catName the cat adventurer',
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: DailyMeowColors.elevated,
          shape: BoxShape.circle,
          border: Border.all(color: DailyMeowColors.borderGold),
        ),
        clipBehavior: Clip.antiAlias,
        child: hasCdn
            ? Stack(
                fit: StackFit.expand,
                children: layerKeys
                    .map(
                      (k) => CachedNetworkImage(
                        imageUrl: '${AppEnv.cdnBaseUrl}/$k',
                        fit: BoxFit.contain,
                        errorWidget: (_, __, ___) => k.startsWith('cat/')
                            ? _PlaceholderCat(size: size)
                            : const SizedBox.shrink(),
                      ),
                    )
                    .toList(),
              )
            : _PlaceholderCat(size: size),
      ),
    );
  }
}

class _PlaceholderCat extends StatelessWidget {
  const _PlaceholderCat({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
        LucideIcons.cat,
        size: size * 0.52,
        color: DailyMeowColors.gold,
      ),
    );
  }
}
