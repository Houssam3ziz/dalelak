import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/rtl_utils.dart';

/// Reusable card for a place with accessibility icons: wheelchair, elevator,
/// accessible bathroom, braille. WCAG: semantic labels, 16–24 radius.
class AccessCard extends StatelessWidget {
  const AccessCard({
    super.key,
    required this.title,
    this.subtitle,
    this.imageUrl,
    this.rating,
    this.distance,
    this.hasWheelchair = false,
    this.hasElevator = false,
    this.hasAccessibleBathroom = false,
    this.hasBraille = false,
    this.onTap,
  });

  final String title;
  final String? subtitle;
  final String? imageUrl;
  final double? rating;
  final String? distance;
  final bool hasWheelchair;
  final bool hasElevator;
  final bool hasAccessibleBathroom;
  final bool hasBraille;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Semantics(
      button: onTap != null,
      label: title,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppTheme.radiusCard),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: RtlUtils.paddingAll(16),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                if (imageUrl != null && imageUrl!.isNotEmpty)
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(AppTheme.radiusCard),
                    child: Image.network(
                      imageUrl!,
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 120,
                        color: theme.colorScheme.surfaceContainerHighest,
                        child: Icon(
                          Icons.place,
                          size: 48,
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
                    height: 120,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surfaceContainerHighest,
                      borderRadius:
                          BorderRadius.circular(AppTheme.radiusCard),
                    ),
                    child: Icon(
                      Icons.place,
                      size: 48,
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: theme.textTheme.titleLarge,
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
                if (rating != null || distance != null) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      if (rating != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.star,
                              size: 18,
                              color: theme.colorScheme.tertiary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              rating!.toStringAsFixed(1),
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      if (rating != null && distance != null)
                        const SizedBox(width: 16),
                      if (distance != null)
                        Text(
                          distance!,
                          style: theme.textTheme.bodyMedium,
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    _AccessIcon(
                      visible: hasWheelchair,
                      icon: Icons.accessible,
                      label: 'Wheelchair accessible',
                    ),
                    _AccessIcon(
                      visible: hasElevator,
                      icon: Icons.elevator,
                      label: 'Elevator',
                    ),
                    _AccessIcon(
                      visible: hasAccessibleBathroom,
                      icon: Icons.wc,
                      label: 'Accessible bathroom',
                    ),
                    _AccessIcon(
                      visible: hasBraille,
                      icon: Icons.menu_book,
                      label: 'Braille',
                    ),
                  ],
                ),
              ],
            ),
            ),
          ),
        ),
      ),
    );
  }
}

class _AccessIcon extends StatelessWidget {
  const _AccessIcon({
    required this.visible,
    required this.icon,
    required this.label,
  });

  final bool visible;
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    if (!visible) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Semantics(
        label: label,
        child: Icon(
          icon,
          size: 22,
          color: theme.colorScheme.secondary,
        ),
      ),
    );
  }
}
