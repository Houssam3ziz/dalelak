import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dalelak/l10n/app_localizations.dart';
import 'package:dalelak/core/theme/app_theme.dart';
import 'package:dalelak/core/utils/rtl_utils.dart';

import '../cubit/onboarding_cubit.dart';
import '../data/repository/onboarding_repository.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    super.key,
    required this.repository,
    this.onCompleted,
  });

  final OnboardingRepository repository;
  final VoidCallback? onCompleted;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => OnboardingCubit(repository)..setPage(0),
      child: _OnboardingView(onCompleted: onCompleted),
    );
  }
}

class _OnboardingView extends StatefulWidget {
  const _OnboardingView({this.onCompleted});
  final VoidCallback? onCompleted;

  @override
  State<_OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<_OnboardingView> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: RtlUtils.paddingAll(24),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: OnboardingCubit.pageCount,
                  onPageChanged: (i) =>
                      context.read<OnboardingCubit>().setPage(i),
                  itemBuilder: (context, index) => _OnboardingSlide(
                    title: '${l10n.appTitle} - ${index + 1}',
                    subtitle: l10n.appTitleAr,
                  ),
                ),
              ),
              BlocConsumer<OnboardingCubit, int>(
                listener: (context, page) {
                  if (_pageController.hasClients) {
                    _pageController.animateToPage(
                      page,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  }
                },
                builder: (context, page) {
                  final isLast = page >= OnboardingCubit.pageCount - 1;
                  return SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        if (isLast) {
                          await context
                              .read<OnboardingCubit>()
                              .completeOnboarding();
                          if (context.mounted) widget.onCompleted?.call();
                        } else {
                          context.read<OnboardingCubit>().nextPage();
                        }
                      },
                      style: FilledButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(AppTheme.radiusButton),
                        ),
                      ),
                      child: Text(isLast ? l10n.getStarted : l10n.next),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OnboardingSlide extends StatefulWidget {
  const _OnboardingSlide({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  State<_OnboardingSlide> createState() => _OnboardingSlideState();
}

class _OnboardingSlideState extends State<_OnboardingSlide>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: FadeTransition(
        opacity: _fade,
        child: SlideTransition(
          position: _slide,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.title,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                widget.subtitle,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
