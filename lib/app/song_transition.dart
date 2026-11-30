import 'package:flutter/material.dart';

class SongTransition extends StatelessWidget {
  const SongTransition({
    super.key,
    required this.trackId,
    required this.enabled,
    required this.child,
    this.alignment = Alignment.center,
  });

  final String? trackId;
  final bool enabled;
  final Widget child;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    if (!enabled || MediaQuery.disableAnimationsOf(context)) return child;
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 230),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      layoutBuilder: (current, previous) => Stack(
        alignment: alignment,
        children: [
          for (final outgoing in previous)
            Positioned.fill(
              child: IgnorePointer(
                child: ExcludeSemantics(
                  child: Align(alignment: alignment, child: outgoing),
                ),
              ),
            ),
          ?current,
        ],
      ),
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: SlideTransition(
          position: animation.drive(
            Tween(begin: const Offset(.025, 0), end: Offset.zero),
          ),
          child: child,
        ),
      ),
      child: KeyedSubtree(key: ValueKey(trackId), child: child),
    );
  }
}
