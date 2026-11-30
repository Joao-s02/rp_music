import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../playback/listening_stats.dart';
import 'settings_section.dart';

class StatisticsBackupSettings extends StatefulWidget {
  const StatisticsBackupSettings({super.key, required this.stats});

  final ListeningStats stats;

  @override
  State<StatisticsBackupSettings> createState() =>
      _StatisticsBackupSettingsState();
}

class _StatisticsBackupSettingsState extends State<StatisticsBackupSettings> {
  static const _maxBytes = 32 * 1024 * 1024;
  bool _busy = false;

  Future<void> _run(Future<String?> Function() operation) async {
    setState(() => _busy = true);
    String? message;
    try {
      message = await operation();
    } on FormatException {
      message = 'La copia es incompatible, está dañada o supera los 32 MB.';
    } catch (_) {
      message = 'No se pudo completar la operación. Inténtalo de nuevo.';
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (message != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
    }
  }

  Future<String?> _export() async {
    final bytes = utf8.encode(jsonEncode(widget.stats.createBackup()));
    if (bytes.length > _maxBytes) {
      return 'La copia supera los 32 MB.';
    }
    final now = DateTime.now();
    final date = now.toIso8601String().split('T').first;
    final saved = await FilePicker.saveFile(
      fileName: 'rp-music-estadisticas-$date.json',
      mimeType: 'application/json',
      bytes: Uint8List.fromList(bytes),
    );
    return saved == null ? null : 'Copia de estadísticas guardada.';
  }

  Future<String?> _restore() async {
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
        title: const Text('¿Restaurar estadísticas?'),
        content: const Text(
          'La copia sustituirá el historial de escucha de este dispositivo.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Restaurar'),
          ),
        ],
      ),
    );
    if (replace != true || !mounted) return null;
    await widget.stats.restoreBackup(backup);
    return 'Estadísticas restauradas.';
  }

  @override
  Widget build(BuildContext context) => SettingsSection(
    title: 'Historial de escucha',
    children: [
      ListTile(
        leading: const SettingsIcon(Icons.save_alt),
        title: const Text('Guardar copia'),
        subtitle: const Text(
          'Elige dónde guardar el archivo JSON. También puedes subirlo a Drive.',
        ),
        onTap: _busy ? null : () => _run(_export),
      ),
      ListTile(
        leading: const SettingsIcon(Icons.restore_outlined),
        title: const Text('Restaurar copia'),
        subtitle: const Text(
          'Selecciona un archivo de estadísticas de RP Music.',
        ),
        onTap: _busy ? null : () => _run(_restore),
      ),
      if (_busy) const LinearProgressIndicator(),
    ],
  );
}
