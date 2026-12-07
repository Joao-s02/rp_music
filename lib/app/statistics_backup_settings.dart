import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../playback/listening_stats.dart';
import 'library_controller.dart';
import 'settings_section.dart';

class StatisticsBackupSettings extends StatefulWidget {
  const StatisticsBackupSettings({
    super.key,
    required this.stats,
    this.library,
  });

  final ListeningStats stats;
  final LibraryController? library;

  @override
  State<StatisticsBackupSettings> createState() =>
      _StatisticsBackupSettingsState();
}

class _StatisticsBackupSettingsState extends State<StatisticsBackupSettings> {
  static const _maxBytes = 32 * 1024 * 1024;
  bool _busy = false;

  Future<void> _run(Future<String?> Function() operation) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    String? message;
    try {
      message = await operation();
    } on FormatException {
      message = l10n.backupIncompatible;
    } catch (_) {
      message = l10n.operationFailedTryAgain;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (message != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<String?> _export() async {
    final l10n = context.l10n;
    final bytes = utf8.encode(jsonEncode(widget.stats.createBackup()));
    if (bytes.length > _maxBytes) {
      return l10n.backupExceeds32Mb;
    }
    final now = DateTime.now();
    final date = now.toIso8601String().split('T').first;
    final saved = await FilePicker.saveFile(
      fileName: 'rp-music-estadisticas-$date.json',
      mimeType: 'application/json',
      bytes: Uint8List.fromList(bytes),
    );
    return saved == null ? null : l10n.backupSaved;
  }

  Future<String?> _restore() async {
    final l10n = context.l10n;
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (file == null || !mounted) return null;
    final length = await file.length();
    if (length != null && length > _maxBytes) throw const FormatException();
    final bytes = await file.readAsBytes();
    if (bytes.length > _maxBytes) throw const FormatException();
    final backup = jsonDecode(utf8.decode(bytes));
    if (!mounted) return null;
    final replace = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.restoreStatsTitle),
        content: Text(l10n.restoreStatsConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.restoreAction),
          ),
        ],
      ),
    );
    if (replace != true || !mounted) return null;
    await widget.stats.restoreBackup(backup);
    return l10n.statsRestored;
  }

  Future<String?> _exportPlaylists() async {
    final library = widget.library;
    if (library == null) return null;
    final l10n = context.l10n;
    final bytes = utf8.encode(jsonEncode(library.createPlaylistsBackup()));
    if (bytes.length > _maxBytes) {
      return l10n.backupExceeds32Mb;
    }
    final now = DateTime.now();
    final date = now.toIso8601String().split('T').first;
    final saved = await FilePicker.saveFile(
      fileName: 'rp-music-listas-$date.json',
      mimeType: 'application/json',
      bytes: Uint8List.fromList(bytes),
    );
    return saved == null ? null : l10n.playlistsBackupSaved;
  }

  Future<String?> _restorePlaylists() async {
    final library = widget.library;
    if (library == null) return null;
    final l10n = context.l10n;
    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (file == null || !mounted) return null;
    final length = await file.length();
    if (length != null && length > _maxBytes) throw const FormatException();
    final bytes = await file.readAsBytes();
    if (bytes.length > _maxBytes) throw const FormatException();
    final backup = jsonDecode(utf8.decode(bytes));
    if (backup is! Map ||
        backup['schema'] != 1 ||
        backup['kind'] != 'rp_music_playlists') {
      throw const FormatException();
    }
    if (!mounted) return null;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.restorePlaylistsTitle),
        content: Text(l10n.restorePlaylistsConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.restoreAction),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return null;
    final counts = await library.restorePlaylistsBackup(backup);
    return l10n.playlistsBackupRestored(counts.playlists, counts.favorites);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SettingsSection(
          title: l10n.listeningHistorySection,
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.save_alt),
              title: Text(l10n.saveBackup),
              subtitle: Text(l10n.saveBackupSubtitle),
              onTap: _busy ? null : () => _run(_export),
            ),
            ListTile(
              leading: const SettingsIcon(Icons.restore_outlined),
              title: Text(l10n.restoreBackup),
              subtitle: Text(l10n.restoreBackupSubtitle),
              onTap: _busy ? null : () => _run(_restore),
            ),
            if (_busy && widget.library == null)
              const LinearProgressIndicator(),
          ],
        ),
        if (widget.library != null)
          SettingsSection(
            title: l10n.playlistsBackupSection,
            children: [
              ListTile(
                leading: const SettingsIcon(Icons.playlist_add_check_outlined),
                title: Text(l10n.exportPlaylistsTitle),
                subtitle: Text(l10n.exportPlaylistsSubtitle),
                onTap: _busy ? null : () => _run(_exportPlaylists),
              ),
              ListTile(
                leading: const SettingsIcon(Icons.playlist_play_outlined),
                title: Text(l10n.restorePlaylistsTitle),
                subtitle: Text(l10n.restorePlaylistsSubtitle),
                onTap: _busy ? null : () => _run(_restorePlaylists),
              ),
              if (_busy) const LinearProgressIndicator(),
            ],
          ),
      ],
    );
  }
}
