import 'dart:ui' as ui;
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import '../domain/lyrics.dart';
import '../themes/theme_library.dart';

class LyricBackdrop extends StatelessWidget {
  const LyricBackdrop({
    super.key,
    this.position = Duration.zero,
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
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final glass = theme.extension<MusicAppearance>()?.isGlass == true;
    final amoled = dark && colors.surface == Colors.black && !glass;
    if (amoled) {
      return DecoratedBox(
        decoration: const BoxDecoration(color: Colors.black),
        child: Material(type: MaterialType.transparency, child: child),
      );
    }
    if (glass) {
      return Stack(
        fit: StackFit.expand,
        children: [
          ColoredBox(color: colors.surface),
          if (cover != null)
            Positioned.fill(
              child: RepaintBoundary(
                child: ClipRect(
                  child: ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(
                      sigmaX: 32,
                      sigmaY: 32,
                      tileMode: ui.TileMode.clamp,
                    ),
                    child: Image(
                      image: cover!,
                      fit: BoxFit.cover,
                      gaplessPlayback: true,
                      excludeFromSemantics: true,
                      errorBuilder: (_, _, _) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            ),
          IgnorePointer(
            child: ColoredBox(
              color: dark ? const Color(0x99000000) : const Color(0xbbffffff),
            ),
          ),
          Material(type: MaterialType.transparency, child: child),
        ],
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(color: colors.surface),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(-0.55, -0.52),
                  radius: 1.2,
                  colors: [
                    colors.primary.withValues(alpha: dark ? 0.16 : 0.09),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.75, 0.58),
                  radius: 1.0,
                  colors: [
                    colors.secondary.withValues(alpha: dark ? 0.11 : 0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          if (cover != null)
            Positioned.fill(
              child: RepaintBoundary(
                child: ClipRect(
                  child: ImageFiltered(
                    imageFilter: ui.ImageFilter.blur(
                      sigmaX: 28,
                      sigmaY: 28,
                      tileMode: ui.TileMode.clamp,
                    ),
                    child: Image(
                      image: cover!,
                      fit: BoxFit.cover,
                      gaplessPlayback: true,
                      excludeFromSemantics: true,
                      color: colors.surface.withValues(
                        alpha: dark ? 0.72 : 0.78,
                      ),
                      colorBlendMode: BlendMode.srcATop,
                      errorBuilder: (_, _, _) => const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    colors.surface.withValues(alpha: dark ? 0.10 : 0.08),
                    colors.surface.withValues(alpha: dark ? 0.78 : 0.72),
                  ],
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
    this.distance = 1,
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
  final int distance;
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
    final inactiveAlpha = widget.distance <= 1
        ? 0.48
        : (widget.distance == 2 ? 0.32 : 0.22);
    final dimmed = colors.onSurface.withValues(alpha: inactiveAlpha);
    final futureWord = colors.onSurface.withValues(alpha: .30);
    final style = TextStyle(
      fontFamily: 'Plus Jakarta Sans',
      fontSize: widget.size,
      height: 1.28,
      fontWeight: FontWeight.w800,
      letterSpacing: -.65,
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
                    color: colors.primary.withValues(alpha: .18 * emphasis),
                    blurRadius: 24,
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
        final blur = (!widget.active && widget.distance <= 3)
            ? (focus
                  ? 2.4 * (1 - emphasis)
                  : widget.blurInactive
                  ? 1.2 * (1 - emphasis)
                  : 0.0)
            : 0.0;
        final phraseContent = line.words.isEmpty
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
              );
        return Transform.scale(
          scale: focus
              ? 1
              : widget.motion == 'Pulso'
              ? 1 + (widget.active ? .055 * math.sin(math.pi * emphasis) : 0)
              : .96 + .04 * emphasis,
          alignment: alignment,
          child: blur > 0
              ? ImageFiltered(
                  imageFilter: ui.ImageFilter.blur(sigmaX: blur, sigmaY: blur),
                  child: phraseContent,
                )
              : phraseContent,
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
    this.compact = false,
  });
  final String title, artist;
  final ImageProvider? cover;
  final bool compact;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final glass = theme.extension<MusicAppearance>()?.isGlass == true;
    final primaryInk = glass
        ? (dark ? Colors.white : Colors.black87)
        : colors.onSurface;
    final mutedInk = glass
        ? primaryInk.withValues(alpha: 0.72)
        : colors.onSurfaceVariant;
    final coverSize = compact ? 40.0 : 48.0;
    final radius = compact ? 10.0 : 12.0;
    final cleanArtist = artist.trim();
    return Row(
      children: [
        DecoratedBox(
          position: DecorationPosition.foreground,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: (dark ? Colors.white : Colors.black).withValues(
                alpha: dark ? 0.12 : 0.08,
              ),
              width: 0.8,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(radius),
            child: SizedBox.square(
              dimension: coverSize,
              child: cover == null
                  ? ColoredBox(
                      color: colors.surfaceContainerHigh,
                      child: Icon(
                        Icons.music_note,
                        size: compact ? 20 : 24,
                        color: mutedInk,
                      ),
                    )
                  : Image(
                      image: cover!,
                      fit: BoxFit.cover,
                      gaplessPlayback: true,
                      errorBuilder: (_, _, _) => Icon(
                        Icons.music_note,
                        size: compact ? 20 : 24,
                        color: mutedInk,
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontFamily: 'Plus Jakarta Sans',
                  fontSize: compact ? 15 : 17,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.25,
                  color: primaryInk,
                ),
              ),
              if (cleanArtist.isNotEmpty)
                Text(
                  cleanArtist,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: compact ? 12.5 : 13.5,
                    color: mutedInk,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
