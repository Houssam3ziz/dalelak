import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:dalelak/core/theme/app_theme.dart';
import 'package:dalelak/core/utils/profile_validators.dart';
import 'package:dalelak/core/utils/rtl_utils.dart';
import 'package:dalelak/core/widgets/app_header.dart';
import 'package:dalelak/features/auth/cubit/auth_cubit.dart';
import 'package:dalelak/features/profile/data/model/user_preferences.dart';
import 'package:dalelak/features/profile/data/model/user_profile_data.dart';
import 'package:dalelak/features/profile/data/repository/profile_repository.dart';
import 'package:dalelak/core/settings/settings_cubit.dart';
import 'package:dalelak/l10n/app_localizations.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.profileRepository});

  final ProfileRepository profileRepository;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  UserProfileData? _profile;
  bool _prefWheelchair = false;
  Future<void>? _loadFuture;

  Future<void> _loadProfile(String uid) async {
    final profile = await widget.profileRepository.getProfile(uid);
    final prefs = await widget.profileRepository.getPreferences();
    if (mounted) {
      setState(() {
        _profile = profile;
        _prefWheelchair = prefs.showOnlyWheelchairAccessible;
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final uid = context.read<AuthCubit>().state.user?.uid;
    if (uid != null && _loadFuture == null) {
      _loadFuture = _loadProfile(uid);
    }
  }

  String _displayName(BuildContext context) {
    if (_profile != null) {
      final first = _profile!.firstName?.trim() ?? '';
      final last = _profile!.lastName?.trim() ?? '';
      if (first.isNotEmpty || last.isNotEmpty) {
        return '$first $last'.trim();
      }
    }
    final user = context.read<AuthCubit>().state.user;
    if (user?.displayName != null && user!.displayName!.trim().isNotEmpty) {
      return user.displayName!;
    }
    return 'User';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final authCubit = context.watch<AuthCubit>();
    final uid = authCubit.state.user?.uid;

    return Scaffold(
      appBar: AppHeader(title: l10n.profile),
      body: uid == null
          ? const Center(child: Text('Not signed in'))
          : FutureBuilder<void>(
              future: _loadFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting &&
                    _profile == null) {
                  return const Center(child: CircularProgressIndicator());
                }
                return ListView(
                  padding: RtlUtils.paddingAll(16),
                  children: [
                    const SizedBox(height: 16),
                    Center(
                      child: CircleAvatar(
                        radius: 40,
                        backgroundColor: theme.colorScheme.primaryContainer,
                        child: Icon(
                          Icons.person,
                          size: 40,
                          color: theme.colorScheme.onPrimaryContainer,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Center(
                      child: Text(
                        _displayName(context),
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    const SizedBox(height: 32),
                    ListTile(
                      leading: const Icon(Icons.language),
                      title: Text(l10n.language),
                      onTap: () => _showLanguageSheet(context),
                    ),
                    ListTile(
                      leading: const Icon(Icons.palette_outlined),
                      title: Text(l10n.theme),
                      onTap: () => _showThemeSheet(context),
                    ),
                    ListTile(
                      leading: const Icon(Icons.accessible),
                      title: Text(l10n.accessibilityPreferences),
                      onTap: () => _showAccessibilitySheet(context),
                    ),
                    ListTile(
                      leading: const Icon(Icons.edit),
                      title: Text(l10n.editProfile),
                      onTap: () => _showEditProfileSheet(context, uid),
                    ),
                    const Divider(height: 32),
                    ListTile(
                      leading: Icon(
                        Icons.logout,
                        color: theme.colorScheme.error,
                      ),
                      title: Text(
                        l10n.signOut,
                        style: TextStyle(
                          color: theme.colorScheme.error,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onTap: () => _showSignOutSheet(context),
                    ),
                  ],
                );
              },
            ),
    );
  }

  void _showLanguageSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsCubit>();
    final current = settings.resolveLocale().languageCode;

    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.languageSheetTitle,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              ListTile(
                title: Text(l10n.english),
                selected: current == 'en',
                onTap: () {
                  settings.setLocale(const Locale('en'));
                  Navigator.of(ctx).pop();
                },
              ),
              ListTile(
                title: Text(l10n.arabic),
                selected: current == 'ar',
                onTap: () {
                  settings.setLocale(const Locale('ar'));
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showThemeSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.read<SettingsCubit>();
    final current = settings.state.themeMode;

    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.themeSheetTitle,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.light_mode),
                title: Text(l10n.light),
                selected: current == ThemeMode.light,
                onTap: () {
                  settings.setThemeMode(ThemeMode.light);
                  Navigator.of(ctx).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.dark_mode),
                title: Text(l10n.dark),
                selected: current == ThemeMode.dark,
                onTap: () {
                  settings.setThemeMode(ThemeMode.dark);
                  Navigator.of(ctx).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.brightness_auto),
                title: Text(l10n.system),
                selected: current == ThemeMode.system,
                onTap: () {
                  settings.setThemeMode(ThemeMode.system);
                  Navigator.of(ctx).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showAccessibilitySheet(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.accessibilitySheetTitle,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  SwitchListTile(
                    title: Text(l10n.showOnlyWheelchairAccessible),
                    value: _prefWheelchair,
                    onChanged: (v) async {
                      setModalState(() => _prefWheelchair = v);
                      final prefs = await widget.profileRepository.getPreferences();
                      await widget.profileRepository.savePreferences(
                        prefs.copyWith(showOnlyWheelchairAccessible: v),
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showEditProfileSheet(BuildContext context, String uid) {
    final l10n = AppLocalizations.of(context)!;
    // Use loaded profile (includes data saved at sign-up) so the form is pre-filled
    final profile = _profile ?? const UserProfileData();

    if (!profile.canEdit) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.profileEditAfterDays(profile.daysUntilNextEdit)),
        ),
      );
      return;
    }

    final firstNameController = TextEditingController(text: profile.firstName ?? '');
    final lastNameController = TextEditingController(text: profile.lastName ?? '');
    final phoneController = TextEditingController(text: profile.phone ?? '');
    final addressController = TextEditingController(text: profile.address ?? '');
    final emailController = TextEditingController(text: profile.email ?? '');
    final formKey = GlobalKey<FormState>();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.4,
        maxChildSize: 0.95,
        expand: false,
        builder: (ctx, scrollController) => SafeArea(
          child: Padding(
            padding: EdgeInsets.only(
              left: 24,
              right: 24,
              top: 24,
              bottom: 24 + MediaQuery.of(ctx).viewPadding.bottom,
            ),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    l10n.editProfileSheetTitle,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      controller: scrollController,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: firstNameController,
                            decoration: InputDecoration(
                              labelText: l10n.firstName,
                              hintText: l10n.firstNameHint,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                              if (!ProfileValidators.isFirstNameValid(v)) return l10n.nameTooLong;
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: lastNameController,
                            decoration: InputDecoration(
                              labelText: l10n.lastName,
                              hintText: l10n.lastNameHint,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                              if (!ProfileValidators.isLastNameValid(v)) return l10n.nameTooLong;
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: phoneController,
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              labelText: l10n.phone,
                              hintText: l10n.phoneHint,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                              if (!ProfileValidators.isPhoneValid(v)) return l10n.invalidPhone;
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: addressController,
                            decoration: InputDecoration(
                              labelText: l10n.address,
                              hintText: l10n.addressHint,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                              if (!ProfileValidators.isAddressValid(v)) return l10n.fieldRequired;
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: l10n.email,
                              hintText: l10n.emailHint,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(AppTheme.radiusCard),
                              ),
                            ),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return l10n.fieldRequired;
                              if (!ProfileValidators.isEmailValid(v)) return l10n.invalidEmail;
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(ctx).pop(),
                          child: Text(l10n.cancel),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: FilledButton(
                          onPressed: () async {
                            if (formKey.currentState?.validate() != true) return;
                            final updated = UserProfileData(
                              firstName: firstNameController.text.trim(),
                              lastName: lastNameController.text.trim(),
                              phone: phoneController.text.trim(),
                              address: addressController.text.trim(),
                              email: emailController.text.trim(),
                              lastProfileUpdateAt: DateTime.now(),
                            );
                            await widget.profileRepository.saveProfile(uid, updated);
                            if (ctx.mounted) {
                              setState(() => _profile = updated);
                              ScaffoldMessenger.of(ctx).showSnackBar(
                                SnackBar(content: Text(l10n.profileUpdated)),
                              );
                              Navigator.of(ctx).pop();
                            }
                          },
                          child: Text(l10n.save),
                        ),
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

  void _showSignOutSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                l10n.signOutSheetTitle,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Text(l10n.confirmSignOut),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: Text(l10n.no),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FilledButton(
                      onPressed: () async {
                        Navigator.of(ctx).pop();
                        await context.read<AuthCubit>().signOut();
                        if (context.mounted) context.go('/auth');
                      },
                      style: FilledButton.styleFrom(
                        backgroundColor: Theme.of(ctx).colorScheme.error,
                      ),
                      child: Text(l10n.yes),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

extension on UserPreferences {
  UserPreferences copyWith({bool? showOnlyWheelchairAccessible}) {
    return UserPreferences(
      localeLanguageCode: localeLanguageCode,
      themeModeIndex: themeModeIndex,
      showOnlyWheelchairAccessible:
          showOnlyWheelchairAccessible ?? this.showOnlyWheelchairAccessible,
    );
  }
}
