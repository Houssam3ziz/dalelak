import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// Custom header: large title (with "دليلك") on start, profile and notification icons on end.
/// WCAG: 48dp min touch targets, semantic labels for icons.
class AppHeader extends StatelessWidget implements PreferredSizeWidget {
  const AppHeader({
    super.key,
    this.title,
    this.showTitleAr = true,
    this.onProfileTap,
    this.onNotificationTap,
  });

  final String? title;
  final bool showTitleAr;
  final VoidCallback? onProfileTap;
  final VoidCallback? onNotificationTap;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final titleText = title ?? AppConstants.appName;
    return Semantics(
      label: titleText,
      child: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            Text(
              titleText,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            if (showTitleAr) ...[
              const SizedBox(width: 8),
              Text(
                AppConstants.appNameAr,
                style: theme.textTheme.titleLarge?.copyWith(
                  color: theme.colorScheme.primary,
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (onNotificationTap != null)
            Semantics(
              label: 'Notifications',
              button: true,
              child: IconButton(
                onPressed: onNotificationTap,
                icon: const Icon(Icons.notifications_outlined),
                style: IconButton.styleFrom(
                  minimumSize: const Size(
                    AppConstants.minTouchTargetSize,
                    AppConstants.minTouchTargetSize,
                  ),
                ),
              ),
            ),
          if (onProfileTap != null)
            Semantics(
              label: 'Profile',
              button: true,
              child: IconButton(
                onPressed: onProfileTap,
                icon: const Icon(Icons.person_outline),
                style: IconButton.styleFrom(
                  minimumSize: const Size(
                    AppConstants.minTouchTargetSize,
                    AppConstants.minTouchTargetSize,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
