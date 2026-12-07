import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Preview a destination during a drag. Ordinary taps and keyboard navigation
/// remain owned by NavigationBar.
class SlideNavigation extends StatefulWidget {
  const SlideNavigation({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.destinations,
    this.haptics = true,
  });
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<Widget> destinations;
  final bool haptics;
  @override
  State<SlideNavigation> createState() => _SlideNavigationState();
}

class _SlideNavigationState extends State<SlideNavigation> {
  int? preview;
  int? indexAt(Offset point) {
    final size = context.size!;
    if (!(Offset.zero & size).inflate(12).contains(point)) return null;
    final count = widget.destinations.length;
    final index = (point.dx / size.width * count).floor().clamp(0, count - 1);
    return Directionality.of(context) == TextDirection.rtl
        ? count - 1 - index
        : index;
  }

  void highlight(int? next) {
    if (preview == next) return;
    if (next != null &&
        next != (preview ?? widget.selectedIndex) &&
        widget.haptics &&
        Theme.of(context).platform == TargetPlatform.android) {
      HapticFeedback.selectionClick();
    }
    setState(() => preview = next);
  }

  @override
  Widget build(BuildContext context) {
    final selected = preview ?? widget.selectedIndex;
    final count = widget.destinations.length;
    final reduced = MediaQuery.disableAnimationsOf(context);
    // Flutter can end an accepted drag on pointer cancellation too.
    // Commit only on a real release inside the bar.
    return Listener(
      onPointerUp: (event) {
        if (preview == null) return;
        final target = indexAt(event.localPosition);
        highlight(null);
        if (target != null && target != widget.selectedIndex) {
          widget.onDestinationSelected(target);
        }
      },
      onPointerCancel: (_) => highlight(null),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        excludeFromSemantics: true,
        onHorizontalDragStart: (event) =>
            highlight(indexAt(event.localPosition)),
        onHorizontalDragUpdate: (event) =>
            highlight(indexAt(event.localPosition)),
        onHorizontalDragCancel: () => highlight(null),
        onHorizontalDragEnd: (_) => highlight(null),
        child: Stack(
          children: [
            NavigationBar(
              labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
              animationDuration: reduced
                  ? Duration.zero
                  : const Duration(milliseconds: 160),
              selectedIndex: selected,
              onDestinationSelected: widget.onDestinationSelected,
              destinations: widget.destinations,
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedAlign(
                  alignment: AlignmentDirectional(
                    -1 + 2 * selected / (count - 1),
                    0,
                  ),
                  duration: reduced
                      ? Duration.zero
                      : const Duration(milliseconds: 115),
                  curve: Curves.easeOut,
                  child: FractionallySizedBox(
                    widthFactor: 1 / count,
                    heightFactor: .92,
                    child: AnimatedOpacity(
                      duration: reduced
                          ? Duration.zero
                          : const Duration(milliseconds: 90),
                      opacity: preview == null ? 0 : 1,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(28),
                          color: Theme.of(context).colorScheme.primary
                              .withValues(alpha: .13),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
