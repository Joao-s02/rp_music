import 'dart:ui' as ui;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../domain/lyrics.dart';

class LyricBackdrop extends StatelessWidget {
  const LyricBackdrop({
    super.key,
    required this.position,
    required this.child,
    this.cover,
    this.animate = true,
  });
  final ImageProvider? cover;
  final Duration position;
  final Widget child;
  final bool animate;
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final reduceMotion = !animate || MediaQuery.disableAnimationsOf(context);
    final phase = reduceMotion ? 0.0 : position.inMilliseconds / 18000;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: dark ? const Color(0xff090b16) : const Color(0xfff6f3fd),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 700),
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(-.6 + math.sin(phase) * .3, -.5),
                  radius: 1.4,
                  colors: [
                    const Color(0xff7943cb).withValues(alpha: dark ? .24 : .09),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: AnimatedContainer(
              duration: reduceMotion
                  ? Duration.zero
                  : const Duration(milliseconds: 700),
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(.8, .5 + math.cos(phase) * .25),
                  radius: 1,
                  colors: [
                    const Color(0xff47efe0).withValues(alpha: dark ? .12 : .08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          if (cover != null)
            Positioned.fill(
              child: ClipRect(
                child: ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(
                    sigmaX: 26,
                    sigmaY: 26,
                    tileMode: ui.TileMode.clamp,
                  ),
                  child: Image(
                    image: cover!,
                    fit: BoxFit.cover,
                    color:
                        (dark
                                ? const Color(0xff090b16)
                                : const Color(0xfff6f3fd))
                            .withValues(alpha: .76),
                    colorBlendMode: BlendMode.srcATop,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ),
            ),
          Material(type: MaterialType.transparency, child: child),
        ],
      ),
    );
  }
}

class LyricPhrase extends StatefulWidget {
  const LyricPhrase({
    super.key,
    required this.line,
    required this.position,
    required this.active,
    this.blurInactive = false,
    this.motion = 'Original RP',
    this.end,
    this.size = 34,
    this.animate = true,
    this.readPlayingPosition,
  });
  final LyricLine line;
  final Duration position;
  final bool active;
  final String motion;
  final Duration? end;
  final bool blurInactive;
  final double size;
  final bool animate;
  final Duration? Function()? readPlayingPosition;

  @override
  State<LyricPhrase> createState() => _LyricPhraseState();
}

class _LyricPhraseState extends State<LyricPhrase>
    with SingleTickerProviderStateMixin {
  static const wordFade = Duration(milliseconds: 240);
  Ticker? _ticker;
  Duration? _framePosition;

  bool get _animate =>
      widget.animate && !MediaQuery.disableAnimationsOf(context);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _updateTicker();
  }

  @override
  void didUpdateWidget(LyricPhrase oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.line != widget.line ||
        oldWidget.position != widget.position ||
        oldWidget.active != widget.active) {
      _framePosition = null;
    }
    _updateTicker();
  }

  Duration get _tickerEnd => widget.motion == 'Karaoke'
      ? widget.end ?? widget.line.time + const Duration(seconds: 4)
      : (widget.line.words.lastOrNull?.time ?? Duration.zero) + wordFade;

  void _updateTicker() {
    final words = widget.line.words;
    final karaoke = widget.motion == 'Karaoke';
    if (!_animate ||
        !widget.active ||
        (!karaoke && words.isEmpty) ||
        widget.readPlayingPosition == null ||
        widget.position >= _tickerEnd) {
      _ticker?.stop();
      return;
    }
    final ticker = _ticker ??= createTicker((_) {
      final position = widget.readPlayingPosition?.call();
      if (position == null) {
        _ticker?.stop();
        return;
      }
      if (position != (_framePosition ?? widget.position)) {
        setState(() => _framePosition = position);
      }
      if (position >= _tickerEnd) _ticker?.stop();
    });
    if (!ticker.isActive) ticker.start();
  }

  @override
  void dispose() {
    _ticker?.dispose();
    super.dispose();
  }

  double _wordLight(int index, Duration position, bool animate) {
    final words = widget.line.words;
    final elapsed = position - words[index].time;
    if (elapsed.isNegative) return 0;
    if (!animate) return 1;
    final next = words.elementAtOrNull(index + 1);
    final available = next == null ? wordFade : next.time - words[index].time;
    if (available <= Duration.zero) return 1;
    final length = math.min(available.inMicroseconds, wordFade.inMicroseconds);
    return Curves.easeOutCubic.transform(
      (elapsed.inMicroseconds / length).clamp(0.0, 1.0),
    );
  }

  @override
  Widget build(BuildContext context) {
    final line = widget.line;
    final animate = _animate;
    final colors = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final bright = dark ? Colors.white : colors.onSurface;
    final dimmed = colors.onSurface.withValues(alpha: .38);
    final futureWord = colors.onSurface.withValues(alpha: .30);
    final style = TextStyle(
      fontFamily: 'Plus Jakarta Sans',
      fontSize: widget.size,
      height: 1.25,
      fontWeight: FontWeight.w800,
      letterSpacing: -.8,
    );
    final alignment = line.rightAligned
        ? Alignment.centerRight
        : Alignment.centerLeft;
    final textAlign = line.rightAligned ? TextAlign.right : TextAlign.left;
    return TweenAnimationBuilder<double>(
      tween: Tween(end: widget.active ? 1.0 : 0.0),
      duration: animate ? const Duration(milliseconds: 380) : Duration.zero,
      curve: Curves.easeOutCubic,
      builder: (context, emphasis, _) {
        final position = _framePosition ?? widget.position;
        final phraseStyle = style.copyWith(
          color: Color.lerp(dimmed, bright, emphasis),
          shadows: dark && emphasis > 0
              ? [
                  Shadow(
                    color: colors.primary.withValues(alpha: .2 * emphasis),
                    blurRadius: 28,
                  ),
                ]
              : null,
        );
        if (widget.motion == 'Karaoke') {
          final segments = line.words;
          final end = widget.end ?? line.time + const Duration(seconds: 4);
          double fraction(Duration start, Duration stop) =>
              ((position - start).inMicroseconds /
                      math.max(1, (stop - start).inMicroseconds))
                  .clamp(0.0, 1.0);
          Widget sweep(String text, double progress) {
            // Only a partially sung word needs a composited gradient.
            if (progress <= 0 || progress >= 1) {
              return Text(
                text,
                style: style.copyWith(
                  color: progress >= 1 ? colors.primary : dimmed,
                ),
                textAlign: textAlign,
              );
            }
            return ShaderMask(
              blendMode: BlendMode.srcIn,
              shaderCallback: (rect) => LinearGradient(
                colors: [colors.primary, dimmed],
                stops: [progress, progress],
              ).createShader(rect),
              child: Text(text, style: style, textAlign: textAlign),
            );
          }

          if (segments.isEmpty) {
            return sweep(
              line.text,
              widget.active ? fraction(line.time, end) : 0,
            );
          }
          return Text.rich(
            TextSpan(
              style: style,
              children: [
                TextSpan(
                  text: line.leadingText,
                  style: TextStyle(color: dimmed),
                ),
                for (final (index, word) in segments.indexed)
                  WidgetSpan(
                    alignment: PlaceholderAlignment.baseline,
                    baseline: TextBaseline.alphabetic,
                    child: sweep(
                      word.text,
                      widget.active
                          ? fraction(
                              word.time,
                              segments.elementAtOrNull(index + 1)?.time ?? end,
                            )
                          : 0,
                    ),
                  ),
              ],
            ),
            textAlign: textAlign,
          );
        }
        final focus = widget.motion == 'Enfoque suave';
        final blur = focus
            ? 2.4 * (1 - emphasis)
            : widget.blurInactive
            ? 1.2 * (1 - emphasis)
            : 0.0;
        return Transform.scale(
          scale: focus
              ? 1
              : widget.motion == 'Pulso'
              ? 1 + (widget.active ? .055 * math.sin(math.pi * emphasis) : 0)
              : .96 + .04 * emphasis,
          alignment: alignment,
          child: ImageFiltered(
            enabled: blur > 0,
            imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
            child: line.words.isEmpty
                ? Text(
                    line.text.isEmpty ? '♪' : line.text,
                    style: phraseStyle,
                    textAlign: textAlign,
                  )
                : Text.rich(
                    TextSpan(
                      style: phraseStyle,
                      children: [
                        if (line.leadingText.isNotEmpty)
                          TextSpan(text: line.leadingText),
                        for (final (index, word) in line.words.indexed)
                          TextSpan(
                            text: word.text,
                            style: TextStyle(
                              color: Color.lerp(
                                dimmed,
                                Color.lerp(
                                  futureWord,
                                  bright,
                                  _wordLight(index, position, animate),
                                ),
                                emphasis,
                              ),
                            ),
                          ),
                      ],
                    ),
                    textAlign: textAlign,
                  ),
          ),
        );
      },
    );
  }
}

/// Song identity shared by both lyrics modes.
class LyricSongHeader extends StatelessWidget {
  const LyricSongHeader({
    super.key,
    required this.title,
    required this.artist,
    this.cover,
  });
  final String title, artist;
  final ImageProvider? cover;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox.square(
          dimension: 48,
          child: cover == null
              ? ColoredBox(
                  color: Theme.of(context).colorScheme.surfaceContainerHigh,
                  child: const Icon(Icons.music_note),
                )
              : Image(
                  image: cover!,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => const Icon(Icons.music_note),
                ),
        ),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            Text(
              artist,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    ],
  );
}
