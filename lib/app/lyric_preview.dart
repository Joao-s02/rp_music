import 'package:flutter/material.dart';

import '../domain/lyrics.dart';
import '../l10n/l10n.dart';
import 'lyric_stage.dart';

class LyricPreview extends StatefulWidget {
  const LyricPreview({super.key, required this.initial, required this.animate});
  final String initial;
  final bool animate;
  @override
  State<LyricPreview> createState() => _LyricPreviewState();
}

class _LyricPreviewState extends State<LyricPreview>
    with SingleTickerProviderStateMixin {
  late final clock = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  );
  late String motion = widget.initial;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!clock.isAnimating) clock.repeat();
  }

  @override
  void dispose() {
    clock.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.syncedLyrics,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(
              height: 120,
              child: AnimatedBuilder(
                animation: clock,
                builder: (context, _) {
                  final pos = Duration(
                    milliseconds: (clock.value * 6000).round(),
                  );
                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      for (final (index, text) in [
                        l10n.lyricPreviewLine1,
                        l10n.lyricPreviewLine2,
                      ].indexed)
                        LyricPhrase(
                          line: LyricLine(Duration(seconds: index * 3), text),
                          end: Duration(seconds: (index + 1) * 3),
                          position: pos,
                          active: pos.inSeconds ~/ 3 == index,
                          size: 24,
                          motion: motion,
                          animate: widget.animate,
                        ),
                    ],
                  );
                },
              ),
            ),
            for (final (key, label) in [
              ('Original RP', l10n.lyricStyleOriginal),
              ('Karaoke', l10n.lyricStyleKaraoke),
              ('Enfoque suave', l10n.lyricStyleSoftFocus),
              ('Pulso', l10n.lyricStylePulse),
            ])
              ListTile(
                title: Text(label),
                selected: key == motion,
                trailing: key == motion ? const Icon(Icons.check) : null,
                onTap: () => setState(() {
                  motion = key;
                  clock.value = 0;
                }),
              ),
            FilledButton(
              onPressed: () => Navigator.pop(context, motion),
              child: Text(l10n.apply),
            ),
          ],
        ),
      ),
    );
  }
}
