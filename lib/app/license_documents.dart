import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as path;

void registerResourceLicenses() {
  LicenseRegistry.addLicense(() async* {
    final assets = <String, List<String>>{
      'assets/fonts/Inter-OFL.txt': ['Inter'],
      'assets/fonts/PlusJakartaSans-OFL.txt': ['Plus Jakarta Sans'],
      'assets/licenses/hls.js-1.4.10-LICENSE.txt': ['hls.js'],
      'assets/licenses/Apache-2.0.txt': [
        'Material Icons',
        'hls.js',
        if (Platform.isAndroid) ...[
          'AndroidX',
          'Media3',
          'Kotlin',
          'Kotlin Serialization',
          'Kotlin Coroutines',
          'JetBrains Annotations',
          'ReLinker',
          'Guava',
          'FailureAccess',
          'JSpecify',
        ],
      ],
      if (Platform.isAndroid)
        for (final notice in [
          'boost_LICENSE.txt',
          'guava_license.txt',
          'gwt_license.txt',
          'threetenbp_license.txt',
        ])
          'android/app/src/main/assets/licenses/kotlin-stdlib/$notice': [
            'Kotlin',
          ],
      if (Platform.isWindows)
        'third_party/windows_audio/LGPL-3.0.txt': ['libmpv'],
    };
    for (final asset in assets.entries) {
      yield LicenseEntryWithLineBreaks(
        asset.value,
        await rootBundle.loadString(asset.key),
      );
    }
    final rust = jsonDecode(
      await rootBundle.loadString('assets/licenses/rust-mixer.json'),
    ) as List;
    for (final entry in rust) {
      yield LicenseEntryWithLineBreaks(
        List<String>.from(entry['packages'] as List),
        entry['text'] as String,
      );
    }
    if (Platform.isWindows) {
      final directory = Directory(
        path.join(
          path.dirname(Platform.resolvedExecutable),
          'licenses',
          'libmpv',
        ),
      );
      if (await directory.exists()) {
        await for (final file in directory.list(
          recursive: true,
          followLinks: false,
        )) {
          if (file is File && path.basename(file.path) != 'BUILDINFO.txt') {
            final name = path.relative(file.path, from: directory.path);
            yield LicenseEntryWithLineBreaks([
              'libmpv / $name',
            ], utf8.decode(await file.readAsBytes(), allowMalformed: true));
          }
        }
      }
    }
  });
}

class LicenseDocument extends StatefulWidget {
  const LicenseDocument({super.key, required this.title, required this.asset});
  final String title;
  final String asset;

  @override
  State<LicenseDocument> createState() => _LicenseDocumentState();
}

class _LicenseDocumentState extends State<LicenseDocument> {
  late final document = rootBundle.loadString(widget.asset);
  static final links = RegExp(r'\[([^\]]+)\]\(([^)]+)\)');

  TextSpan inline(String text) {
    final spans = <InlineSpan>[];
    var start = 0;
    for (final match in links.allMatches(text)) {
      spans.add(TextSpan(text: text.substring(start, match.start)));
      spans.add(
        TextSpan(text: match[1], semanticsLabel: '${match[1]} (${match[2]})'),
      );
      start = match.end;
    }
    spans.add(TextSpan(text: text.substring(start)));
    return TextSpan(children: spans);
  }

  Iterable<Widget> paragraphs(String source, TextTheme theme) sync* {
    final markdown = widget.asset.endsWith('.md');
    final blocks = source
        .replaceAll('\r\n', '\n')
        .trim()
        .split(RegExp(r'\n\s*\n'));
    for (final block in blocks) {
      if (markdown && block.startsWith('|')) {
        final rows = block
            .split('\n')
            .map(
              (row) => row
                  .split('|')
                  .skip(1)
                  .map((s) => s.trim())
                  .where((s) => s.isNotEmpty)
                  .toList(),
            )
            .toList();
        for (final cells in rows.skip(2)) {
          if (cells.length != rows.first.length) continue;
          yield ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text.rich(inline(cells.first)),
            subtitle: Text.rich(
              inline(
                [
                  for (var i = 1; i < cells.length; i++)
                    '${rows.first[i]}: ${cells[i]}',
                ].join('\n'),
              ),
            ),
          );
        }
      } else {
        for (final part in block.split(RegExp(r'\n(?=- )'))) {
          final heading = markdown && part.startsWith('#');
          final content = markdown
              ? part
                    .replaceFirst(RegExp(r'^#+\s+'), '')
                    .replaceAll('**', '')
                    .replaceAll('`', '')
              : part;
          final value = content.split('\n').map((s) => s.trim()).join(' ');
          yield Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Text.rich(
              markdown ? inline(value) : TextSpan(text: value),
              style: heading
                  ? theme.titleMedium
                  : theme.bodyMedium?.copyWith(height: 1.5),
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(widget.title)),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: FutureBuilder<String>(
            future: document,
            builder: (context, snapshot) {
              if (snapshot.hasError) {
                return const Center(
                  child: Text('No se pudo leer el documento.'),
                );
              }
              if (!snapshot.hasData) {
                return const Center(child: CircularProgressIndicator());
              }
              return SelectionArea(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: paragraphs(
                    snapshot.requireData,
                    Theme.of(context).textTheme,
                  ).toList(),
                ),
              );
            },
          ),
        ),
      ),
    ),
  );
}
