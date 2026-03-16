import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:dalelak/features/auth/cubit/auth_cubit.dart';
import 'package:dalelak/features/auth/data/repository/auth_repository_impl.dart';
import 'package:dalelak/features/auth/ui/auth_page.dart';
import 'package:dalelak/features/home/ui/home_screen.dart';
import 'package:dalelak/features/onboarding/data/repository/onboarding_repository.dart';
import 'package:dalelak/features/onboarding/ui/onboarding_page.dart';
import 'package:dalelak/features/places/ui/places_page.dart';
import 'package:dalelak/features/transport/ui/transport_page.dart';
import 'package:dalelak/features/booking/ui/bookings_page.dart';
import 'package:dalelak/features/profile/data/repository/profile_repository.dart';
import 'package:dalelak/features/profile/ui/profile_page.dart';
import 'package:dalelak/features/splash/cubit/splash_cubit.dart';
import 'package:dalelak/features/splash/ui/splash_page.dart';

import 'nav_destination.dart';

const Duration _kTransitionDuration = Duration(milliseconds: 400);

class AppRouter {
  AppRouter._();

  static const String splash = 'splash';
  static const String onboarding = 'onboarding';
  static const String auth = 'auth';
  static const String main = 'main';

  static GoRouter createRouter({
    required OnboardingRepository onboardingRepository,
    required AuthRepositoryImpl authRepository,
    required ProfileRepository profileRepository,
  }) {
    return GoRouter(
      initialLocation: '/$splash',
      routes: [
        GoRoute(
          path: '/$splash',
          name: splash,
          pageBuilder: (context, state) => _buildFadePage(
            state: state,
            child: BlocProvider(
              create: (_) => SplashCubit(),
              child: _SplashWrapper(
                onboardingRepository: onboardingRepository,
                authRepository: authRepository,
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/$onboarding',
          name: onboarding,
          pageBuilder: (context, state) => _buildSlidePage(
            state: state,
            child: OnboardingPage(
              repository: onboardingRepository,
              onCompleted: () => context.go('/$auth'),
            ),
          ),
        ),
        GoRoute(
          path: '/$auth',
          name: auth,
          pageBuilder: (context, state) => _buildSlidePage(
            state: state,
            child: BlocProvider(
              create: (_) => AuthCubit(authRepository),
              child: AuthPage(
                onSignInSuccess: () => context.go('/$main'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/$main',
          name: main,
          pageBuilder: (context, state) => _buildSlidePage(
            state: state,
            child: BlocProvider(
              create: (_) => AuthCubit(authRepository),
              child: MainShellWithNav(profileRepository: profileRepository),
            ),
          ),
        ),
      ],
    );
  }

  static CustomTransitionPage<void> _buildFadePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: _kTransitionDuration,
      reverseTransitionDuration: _kTransitionDuration,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
    );
  }

  static CustomTransitionPage<void> _buildSlidePage({
    required GoRouterState state,
    required Widget child,
  }) {
    return CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: _kTransitionDuration,
      reverseTransitionDuration: _kTransitionDuration,
      transitionsBuilder: (_, animation, __, child) {
        return SlideTransition(
          position: animation.drive(
            Tween<Offset>(
              begin: const Offset(0.05, 0),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeOutCubic)),
          ),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
    );
  }
}

class _SplashWrapper extends StatefulWidget {
  const _SplashWrapper({
    required this.onboardingRepository,
    required this.authRepository,
  });

  final OnboardingRepository onboardingRepository;
  final AuthRepositoryImpl authRepository;

  @override
  State<_SplashWrapper> createState() => _SplashWrapperState();
}

class _SplashWrapperState extends State<_SplashWrapper> {
  bool _navigated = false;

  Future<void> _navigateNext() async {
    if (_navigated) return;
    final completed =
        await widget.onboardingRepository.hasCompletedOnboarding();
    if (!mounted) return;
    if (_navigated) return;
    _navigated = true;
    if (!completed) {
      context.go('/${AppRouter.onboarding}');
      return;
    }
    if (FirebaseAuth.instance.currentUser == null) {
      context.go('/${AppRouter.auth}');
      return;
    }
    context.go('/${AppRouter.main}');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, bool>(
      listener: (context, isComplete) {
        if (isComplete) _navigateNext();
      },
      child: const SplashPage(),
    );
  }
}

class MainShellWithNav extends StatefulWidget {
  const MainShellWithNav({super.key, required this.profileRepository});

  final ProfileRepository profileRepository;

  @override
  State<MainShellWithNav> createState() => _MainShellWithNavState();
}

class _MainShellWithNavState extends State<MainShellWithNav> {
  int _index = 0;

  List<Widget> get _tabs => [
        const HomeScreen(),
        const PlacesPage(),
        const TransportPage(),
        const BookingsPage(),
        ProfilePage(profileRepository: widget.profileRepository),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _index,
        children: _tabs,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: NavDestination.values
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.name,
              )
            )
            .toList(),
      ),
    );
  }
}
