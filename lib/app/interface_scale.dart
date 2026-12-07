import 'dart:ui' show DisplayFeature;

import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import 'library_controller.dart';
import 'settings_section.dart';

/// Changes the logical viewport for the entire Navigator, including dialogs.
class InterfaceScale extends StatelessWidget {
  const InterfaceScale({super.key, required this.scale, required this.child});

  final double scale;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final inverse = 1 / scale;
    return LayoutBuilder(
      builder: (context, constraints) {
        final viewport = constraints.biggest * inverse;
        final scaledMedia = media.copyWith(
          size: viewport,
          devicePixelRatio: media.devicePixelRatio * scale,
          padding: media.padding * inverse,
          viewPadding: media.viewPadding * inverse,
          viewInsets: media.viewInsets * inverse,
          systemGestureInsets: media.systemGestureInsets * inverse,
          displayFeatures: [
            for (final feature in media.displayFeatures)
              DisplayFeature(
                bounds: Rect.fromLTRB(
                  feature.bounds.left * inverse,
                  feature.bounds.top * inverse,
                  feature.bounds.right * inverse,
                  feature.bounds.bottom * inverse,
                ),
                type: feature.type,
                state: feature.state,
              ),
          ],
        );
        return FittedBox(
          fit: BoxFit.fill,
          child: SizedBox.fromSize(
            size: viewport,
            child: MediaQuery(data: scaledMedia, child: child),
          ),
        );
      },
    );
  }
}

class InterfaceScaleSetting extends StatefulWidget {
  const InterfaceScaleSetting({
    super.key,
    required this.percent,
    required this.onChanged,
  });

  final int percent;
  final ValueChanged<int> onChanged;

  @override
  State<InterfaceScaleSetting> createState() => _InterfaceScaleSettingState();
}

class _InterfaceScaleSettingState extends State<InterfaceScaleSetting> {
  int? _pending;

  @override
  Widget build(BuildContext context) {
    final percent = _pending ?? widget.percent;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          leading: const SettingsIcon(Icons.aspect_ratio_rounded),
          title: Text(context.l10n.interfaceSize),
          subtitle: Text('$percent %'),
          trailing: IconButton(
            tooltip: context.l10n.resetSizeTooltip,
            onPressed: widget.percent == 100
                ? null
                : () => widget.onChanged(100),
            icon: const Icon(Icons.restart_alt_rounded),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          child: Slider(
            value: percent.toDouble(),
            min: minInterfaceScalePercent.toDouble(),
            max: maxInterfaceScalePercent.toDouble(),
            divisions:
                (maxInterfaceScalePercent - minInterfaceScalePercent) ~/ 5,
            label: '$percent %',
            semanticFormatterCallback: (value) => '${value.round()} %',
            onChanged: (value) => setState(() => _pending = value.round()),
            onChangeEnd: (value) {
              setState(() => _pending = null);
              if (value.round() != widget.percent) {
                widget.onChanged(value.round());
              }
            },
          ),
        ),
      ],
    );
  }
}
