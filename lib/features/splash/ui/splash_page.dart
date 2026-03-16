import 'package:flutter/material.dart';

const String _splashImagePath = 'assets/images/splash/splash-one.png';

/// أيقونات إمكانية الوصول (ذوي الهمم) تظهر واحدة تلو الأخرى في الأسفل كأنها تحميل.
final List<_SplashAccessIcon> _splashAccessIcons = [
  _SplashAccessIcon(Icons.accessible, 'Wheelchair accessible'),
  _SplashAccessIcon(Icons.elevator, 'Elevator'),
  _SplashAccessIcon(Icons.wc, 'Accessible bathroom'),
  _SplashAccessIcon(Icons.menu_book, 'Braille'),
  _SplashAccessIcon(Icons.accessibility_new, 'Accessibility'),
  _SplashAccessIcon(Icons.hearing, 'Hearing'),
];

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );
    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0, 0.65, curve: Curves.easeOut),
      ),
    );
    _scale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(0, 0.65, curve: Curves.easeOutCubic),
      ),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final content = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.asset(
            _splashImagePath,
            fit: BoxFit.contain,
            width: 280,
            height: 280,
            errorBuilder: (_, __, ___) => _buildPlaceholder(context),
          ),
        ),
        const SizedBox(height: 24),
      ],
    );

    final iconCount = _splashAccessIcons.length;
    const roundSpan = 0.22;
    final step = roundSpan / iconCount;
    const round1Start = 0.12;
    const round2Start = 0.52;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: FadeTransition(
                  opacity: _fade,
                  child: ScaleTransition(
                    scale: _scale,
                    child: content,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final t = _controller.value.clamp(0.0, 1.0);
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(iconCount, (i) {
                      final start1 = round1Start + i * step;
                      final end1 = start1 + step * 0.85;
                      final start2 = round2Start + i * step;
                      final end2 = start2 + step * 0.85;
                      double opacityT;
                      if (t < round2Start - 0.02) {
                        opacityT = ((t - start1) / (end1 - start1)).clamp(0.0, 1.0);
                      } else if (t > round2Start) {
                        opacityT = ((t - start2) / (end2 - start2)).clamp(0.0, 1.0);
                      } else {
                        opacityT = 0.0;
                      }
                      final opacity = Curves.easeOut.transform(opacityT);
                      final scaleT = opacityT;
                      final scale = 0.4 + 0.6 * Curves.elasticOut.transform(scaleT);
                      final item = _splashAccessIcons[i];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: Opacity(
                          opacity: opacity,
                          child: Transform.scale(
                            scale: scale,
                            child: Semantics(
                              label: item.label,
                              child: Icon(
                                item.icon,
                                size: 28,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Container(
      width: 280,
      height: 280,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Icon(
        Icons.image_outlined,
        size: 80,
        color: Theme.of(context).colorScheme.onSurfaceVariant,
      ),
    );
  }
}

class _SplashAccessIcon {
  const _SplashAccessIcon(this.icon, this.label);
  final IconData icon;
  final String label;
}
