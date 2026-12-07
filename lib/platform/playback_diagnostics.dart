import 'dart:convert';
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app/app_version.dart';
import '../l10n/l10n.dart';
import '../playback/music_handler.dart';
import 'android_notifications.dart';

Future<void> showDiagnostics(
  BuildContext context,
  MusicHandler audio,
  AndroidNotifications? notifications,
) => showDialog<void>(
  context: context,
  builder: (_) => DiagnosticsDialog(audio: audio, notifications: notifications),
);

class DiagnosticsDialog extends StatefulWidget {
  const DiagnosticsDialog({super.key, required this.audio, this.notifications});
  final MusicHandler audio;
  final AndroidNotifications? notifications;
  @override
  State<DiagnosticsDialog> createState() => _DiagnosticsDialogState();
}

class _DiagnosticsDialogState extends State<DiagnosticsDialog> {
  String text = '';
  String? status;
  bool busy = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    text = context.l10n.diagnosticsConsulting;
    refresh();
  }

  Future<void> refresh() async {
    final l10n = context.l10n;
    final native = <String, dynamic>{};
    try {
      native.addAll(await widget.notifications?.diagnostics() ?? {});
    } catch (_) {
      native['query'] = l10n.diagnosticsUnavailable;
    }
    if (!mounted) return;
    final state = widget.audio.playbackState.value;
    setState(() {
      text = [
        l10n.diagnosticsHeader('$appVersion+$appBuild'),
        'UTC: ${DateTime.now().toUtc().toIso8601String()}',
        l10n.diagnosticsPlaybackState(
          state.playing ? l10n.diagnosticsActive : l10n.diagnosticsPaused,
        ),
        l10n.diagnosticsAudioLine(
          state.processingState.name,
          state.position.inSeconds,
          widget.audio.tracks.length,
          widget.audio.index,
        ),
        for (final entry in native.entries) '${entry.key}: ${entry.value}',
        l10n.diagnosticsLastSystemError(
          widget.audio.lastSystemError ?? l10n.diagnosticsNoneRecorded,
        ),
        l10n.diagnosticsLastPlaybackError(
          widget.audio.lastPlaybackError ?? l10n.diagnosticsNoneRecorded,
        ),
        l10n.diagnosticsRecentEvents,
        ...widget.audio.diagnosticEvents,
      ].join('\n');
      status = null;
    });
  }

  Future<void> perform(Future<String?> Function() action) async {
    if (busy) return;
    setState(() => busy = true);
    try {
      final value = await action();
      if (mounted) setState(() => status = value);
    } catch (_) {
      if (mounted) {
        setState(() => status = context.l10n.diagnosticsOperationFailed);
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.mediaDiagnostics),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SelectableText(text),
              if (status != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Text(status!),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: busy
              ? null
              : () => perform(() async {
                  await Clipboard.setData(ClipboardData(text: text));
                  return l10n.diagnosticsTextCopied;
                }),
          child: Text(l10n.diagnosticsCopyText),
        ),
        TextButton(
          onPressed: busy
              ? null
              : () => perform(() async {
                  final saved = await FilePicker.saveFile(
                    fileName: 'RP-Music-diagnostico.txt',
                    bytes: Uint8List.fromList(utf8.encode(text)),
                    mimeType: 'text/plain',
                  );
                  return saved == null
                      ? l10n.diagnosticsExportCancelled
                      : l10n.diagnosticsLogExported;
                }),
          child: Text(l10n.diagnosticsExportLog),
        ),
        TextButton(
          onPressed: busy
              ? null
              : () => perform(() async {
                  final selected = await FilePicker.pickFile(
                    type: FileType.custom,
                    allowedExtensions: ['txt', 'log'],
                  );
                  if (selected?.path == null) {
                    return l10n.diagnosticsImportCancelled;
                  }
                  final file = File(selected!.path!);
                  if (await file.length() > 256 * 1024) {
                    return l10n.diagnosticsLogTooLarge;
                  }
                  final value = utf8.decode(
                    await file.readAsBytes(),
                    allowMalformed: true,
                  );
                  if (mounted) setState(() => text = value);
                  return l10n.diagnosticsLogImported;
                }),
          child: Text(l10n.diagnosticsImportLog),
        ),
        TextButton(
          onPressed: busy ? null : refresh,
          child: Text(l10n.refresh),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.close),
        ),
      ],
    );
  }
}
