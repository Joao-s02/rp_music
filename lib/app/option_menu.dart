import 'package:flutter/material.dart';

import '../themes/theme_library.dart';

Future<T?> showOptionSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool showDragHandle = true,
  bool isScrollControlled = false,
  BoxConstraints? constraints,
  double scrollControlDisabledMaxHeightRatio = 9 / 16,
}) {
  final glass = Theme.of(context).extension<MusicAppearance>()?.isGlass == true;
  return showModalBottomSheet<T>(
    context: context,
    showDragHandle: showDragHandle && !glass,
    isScrollControlled: isScrollControlled,
    constraints: constraints,
    scrollControlDisabledMaxHeightRatio: scrollControlDisabledMaxHeightRatio,
    backgroundColor: glass ? Colors.transparent : null,
    elevation: glass ? 0 : null,
    builder: glass
        ? (sheet) => SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
              child: GlassSurface(
                radius: 26,
                child: Material(
                  type: MaterialType.transparency,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (showDragHandle)
                        Container(
                          width: 32,
                          height: 4,
                          margin: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: Theme.of(sheet).colorScheme.onSurface
                                .withValues(alpha: .32),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      Flexible(
                        child: ListTileTheme.merge(
                          iconColor: Theme.of(sheet).colorScheme.primary,
                          child: builder(sheet),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
        : builder,
  );
}

class CollectionOptions<T> extends StatelessWidget {
  const CollectionOptions({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.itemBuilder,
    required this.onSelected,
    required this.shape,
    required this.color,
  });
  final String tooltip;
  final Widget icon;
  final List<PopupMenuItem<T>> Function(BuildContext) itemBuilder;
  final ValueChanged<T> onSelected;
  final ShapeBorder shape;
  final Color color;
  @override
  Widget build(BuildContext context) {
    if (Theme.of(context).extension<MusicAppearance>()?.isGlass != true) {
      return PopupMenuButton<T>(
        tooltip: tooltip,
        icon: icon,
        shape: shape,
        color: color,
        itemBuilder: itemBuilder,
        onSelected: onSelected,
      );
    }
    return IconButton(
      tooltip: tooltip,
      icon: icon,
      onPressed: () async {
        final value = await showOptionSheet<T>(
          context: context,
          builder: (sheet) => SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final entry in itemBuilder(sheet))
                  InkWell(
                    onTap: entry.enabled
                        ? () => Navigator.pop(sheet, entry.value)
                        : null,
                    child: entry.child,
                  ),
              ],
            ),
          ),
        );
        if (context.mounted && value != null) onSelected(value);
      },
    );
  }
}

final optionMenuShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.circular(24),
);

PopupMenuItem<T> optionMenuItem<T>(
  T value,
  String label,
  IconData icon, {
  bool enabled = true,
}) => PopupMenuItem(
  value: value,
  enabled: enabled,
  padding: const EdgeInsets.symmetric(horizontal: 8),
  child: OptionMenuRow(label, icon, enabled: enabled),
);

class OptionMenuRow extends StatelessWidget {
  const OptionMenuRow(
    this.label,
    this.icon, {
    super.key,
    this.selected = false,
    this.enabled = true,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final glass =
        Theme.of(context).extension<MusicAppearance>()?.isGlass == true;
    final foreground = selected ? colors.onPrimaryContainer : colors.onSurface;
    return Opacity(
      opacity: enabled ? 1 : .45,
      child: Ink(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: glass ? 15 : 8),
        decoration: ShapeDecoration(
          color: selected
              ? colors.primaryContainer
              : glass
              ? Colors.transparent
              : colors.surfaceContainer,
          shape: const StadiumBorder(),
        ),
        child: Row(
          children: [
            Icon(icon, size: 19, color: selected ? foreground : colors.primary),
            const SizedBox(width: 10),
            Expanded(
              child: Text(label, style: TextStyle(color: foreground)),
            ),
            if (selected)
              Icon(Icons.check_rounded, size: 18, color: foreground),
          ],
        ),
      ),
    );
  }
}
