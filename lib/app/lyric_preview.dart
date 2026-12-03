import 'package:flutter/material.dart';

import '../domain/lyrics.dart';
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
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Letras sincronizadas',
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
                      'Suena la ciudad',
                      'Y sigo el compás',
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
          for (final option in [
            'Original RP',
            'Karaoke',
            'Enfoque suave',
            'Pulso',
          ])
            ListTile(
              title: Text(option),
              selected: option == motion,
              trailing: option == motion ? const Icon(Icons.check) : null,
              onTap: () => setState(() {
                motion = option;
                clock.value = 0;
              }),
            ),
          FilledButton(
            onPressed: () => Navigator.pop(context, motion),
            child: const Text('Aplicar'),
          ),
        ],
      ),
    ),
  );
}
