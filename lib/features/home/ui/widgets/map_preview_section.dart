import 'package:flutter/material.dart';

import 'package:dalelak/core/theme/app_theme.dart';
import 'package:dalelak/core/utils/rtl_utils.dart';

class MapPreviewSection extends StatelessWidget {
  const MapPreviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: RtlUtils.paddingHorizontal(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Map',
            style: theme.textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Container(
            height: 160,
            width: double.infinity,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppTheme.radiusCard),
            ),
            child: Center(
              child: Icon(
                Icons.map_outlined,
                size: 48,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
