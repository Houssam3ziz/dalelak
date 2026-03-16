import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dalelak/core/widgets/app_header.dart';
import 'package:dalelak/core/widgets/app_search_bar.dart';
import 'package:dalelak/core/widgets/primary_button.dart';
import 'package:dalelak/l10n/app_localizations.dart';
import 'package:dalelak/core/utils/rtl_utils.dart';

import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../data/repository/home_repository_impl.dart';
import 'widgets/map_preview_section.dart';
import 'widgets/nearby_place_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Animation<double> _stagger(int step, {int steps = 4}) {
    final start = (step - 1) / steps;
    final end = step / steps;
    return Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(start, end, curve: Curves.easeOutCubic),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return BlocProvider(
      create: (_) => HomeCubit(HomeRepositoryImpl())..load(),
      child: Scaffold(
        appBar: const AppHeader(
          showTitleAr: true,
        ),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: RtlUtils.paddingHorizontal(16),
                child: _AnimatedSection(
                  animation: _stagger(1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      AppSearchBar(
                        hint: l10n.searchHint,
                        onChanged: (q) =>
                            context.read<HomeCubit>().setSearchQuery(q),
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<HomeCubit, HomeState>(
                        builder: (context, state) {
                          return SizedBox(
                            height: 40,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: state.categories.length,
                              itemBuilder: (context, index) {
                                final c = state.categories[index];
                                final label =
                                    isAr ? c.labelAr : c.labelEn;
                                final selected =
                                    state.selectedCategoryId == c.id ||
                                        (state.selectedCategoryId == null &&
                                            c.id == 'all');
                                return Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: FilterChip(
                                    label: Text(label),
                                    selected: selected,
                                    onSelected: (_) => context
                                        .read<HomeCubit>()
                                        .selectCategory(
                                          c.id == 'all' ? null : c.id,
                                        ),
                                  ),
                                );
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 20),
                      Text(
                        l10n.nearbyPlaces,
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 12),
                    ],
                  ),
                ),
              ),
            ),
            BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                return SliverToBoxAdapter(
                  child: _AnimatedSection(
                    animation: _stagger(2),
                    child: SizedBox(
                      height: 220,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: RtlUtils.paddingHorizontal(16),
                        itemCount: state.places.length,
                        itemBuilder: (context, index) {
                          final place = state.places[index];
                          return Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: NearbyPlaceCard(
                              place: place,
                              isAr: isAr,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),
            SliverToBoxAdapter(
              child: _AnimatedSection(
                animation: _stagger(3),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: PrimaryButton(
                    label: l10n.quickBookTransport,
                    semanticLabel: l10n.quickBookTransport,
                    onPressed: () {
                      // Navigate to transport tab or booking
                    },
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: _AnimatedSection(
                animation: _stagger(4),
                child: const MapPreviewSection(),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }
}

class _AnimatedSection extends StatelessWidget {
  const _AnimatedSection({
    required this.animation,
    required this.child,
  });

  final Animation<double> animation;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: animation.drive(
          Tween<Offset>(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOutCubic)),
        ),
        child: child,
      ),
    );
  }
}
