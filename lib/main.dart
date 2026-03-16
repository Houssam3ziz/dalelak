import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'app/navigation/app_router.dart';
import 'core/settings/settings_cubit.dart';
import 'features/auth/data/repository/auth_repository_impl.dart';
import 'features/onboarding/data/repository/onboarding_repository_impl.dart';
import 'features/profile/data/repository/profile_repository_impl.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final prefs = await SharedPreferences.getInstance();

  final onboardingRepo = OnboardingRepositoryImpl(prefs);
  final profileRepo = ProfileRepositoryImpl(prefs);
  final authRepo = AuthRepositoryImpl(profileRepository: profileRepo);

  runApp(
    BlocProvider<SettingsCubit>(
      create: (_) => SettingsCubit(prefs),
      child: DalelakApp(
        router: AppRouter.createRouter(
          onboardingRepository: onboardingRepo,
          authRepository: authRepo,
          profileRepository: profileRepo,
        ),
      ),
    ),
  );
}
