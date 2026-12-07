import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';

class VolumeControl extends StatefulWidget {
  const VolumeControl({
    super.key,
    required this.audio,
    required this.library,
    this.showPercentage = false,
  });
  final bool showPercentage;
  final MusicHandler audio;
  final LibraryController library;
  @override
  State<VolumeControl> createState() => _VolumeControlState();
}

class _VolumeControlState extends State<VolumeControl> {
  double _lastAudible = 1;
  @override
  Widget build(BuildContext context) => StreamBuilder<double>(
    stream: widget.audio.volumeStream,
    initialData: widget.audio.appVolume,
    builder: (context, snapshot) {
      final l10n = context.l10n;
      final volume = (snapshot.data ?? 1).clamp(0.0, 1.0);
      return Row(
        children: [
          IconButton(
            tooltip: volume == 0 ? l10n.unmute : l10n.mute,
            color: widget.showPercentage
                ? Theme.of(context).colorScheme.primary
                : null,
            icon: Icon(volume == 0 ? Icons.volume_off : Icons.volume_up),
            onPressed: () {
              if (volume > 0) _lastAudible = volume;
              final next = volume == 0 ? _lastAudible : 0.0;
              widget.audio.setAppVolume(next);
              widget.library.setVolume(next);
            },
          ),
          Expanded(
            child: Slider(
              semanticFormatterCallback: (value) =>
                  l10n.volumePercentSemantic((value * 100).round()),
              value: volume,
              label: '${(volume * 100).round()}%',
              onChanged: widget.audio.setAppVolume,
              onChangeEnd: widget.library.setVolume,
            ),
          ),
          if (widget.showPercentage)
            SizedBox(
              width: 56,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: Text(
                  '${(volume * 100).round()}%',
                  textAlign: TextAlign.end,
                ),
              ),
            ),
        ],
      );
    },
  );
}
