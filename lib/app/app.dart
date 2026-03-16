import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:dalelak/l10n/app_localizations.dart';
import 'package:dalelak/core/theme/app_theme.dart';
import 'package:dalelak/core/settings/settings_cubit.dart';

/// Root app widget. Requires [SettingsCubit] from parent and [router] passed in.
class DalelakApp extends StatelessWidget {
  const DalelakApp({
    super.key,
    required this.router,
  });

  final GoRouter router;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      buildWhen: (a, b) =>
          a.locale != b.locale || a.themeMode != b.themeMode,
      builder: (context, state) {
        final settings = context.read<SettingsCubit>();
        final locale = settings.resolveLocale();
        return MaterialApp.router(
          title: 'Dalelak',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: state.themeMode,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        );
      },
    );
  }
}
