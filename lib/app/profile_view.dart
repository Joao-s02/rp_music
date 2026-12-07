import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../playback/listening_stats.dart';
import '../playback/music_handler.dart';
import 'library_controller.dart';
import 'settings_section.dart';
import 'statistics_view.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, required this.photo, this.radius = 20});

  final Uint8List? photo;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: radius,
      backgroundColor: colors.surfaceContainerHighest,
      foregroundColor: colors.onSurface,
      foregroundImage: photo == null ? null : MemoryImage(photo!),
      onForegroundImageError: photo == null ? null : (_, _) {},
      child: const Icon(Icons.person_outline_rounded),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    required this.library,
    this.audio,
    this.stats,
  });

  final LibraryController library;
  final MusicHandler? audio;
  final ListeningStats? stats;

  void _openEditor(BuildContext context) => Navigator.of(context).push<void>(
    MaterialPageRoute(builder: (_) => ProfileEditorView(library: library)),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final handler = audio;
    if (handler == null) {
      return ProfileEditorView(library: library);
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profile),
        actions: [
          IconButton(
            tooltip: l10n.editProfile,
            icon: const Icon(Icons.edit_outlined),
            onPressed: () => _openEditor(context),
          ),
        ],
      ),
      body: SafeArea(
        child: ListenableBuilder(
          listenable: library,
          builder: (_, _) => StatisticsView(
            stats: stats,
            library: library,
            audio: handler,
            onEditProfile: () => _openEditor(context),
          ),
        ),
      ),
    );
  }
}

class ProfileEditorView extends StatefulWidget {
  const ProfileEditorView({super.key, required this.library});

  final LibraryController library;

  @override
  State<ProfileEditorView> createState() => _ProfileEditorViewState();
}

class _ProfileEditorViewState extends State<ProfileEditorView> {
  late final _name = TextEditingController(text: widget.library.profileName);
  late Uint8List? _photo = widget.library.profilePhoto;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final file = await FilePicker.pickFile(type: FileType.image);
      if (file == null || !mounted) return;
      const maxBytes = 12 * 1024 * 1024;
      final length = await file.length();
      if (length == null || length > maxBytes) throw const FormatException();
      final bytes = await file.readAsBytes();
      if (!mounted) return;
      if (bytes.length > maxBytes) throw const FormatException();
      final buffer = await ui.ImmutableBuffer.fromUint8List(bytes);
      try {
        final image = await ui.ImageDescriptor.encoded(buffer);
        try {
          await _readAvatar(image);
        } finally {
          image.dispose();
        }
      } finally {
        buffer.dispose();
      }
    } catch (_) {
      if (mounted) {
        setState(() => _error = context.l10n.profileInvalidImage);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _readAvatar(ui.ImageDescriptor image) async {
    final landscape = image.width >= image.height;
    final codec = await image.instantiateCodec(
      targetWidth: landscape ? 192 : null,
      targetHeight: landscape ? null : 192,
    );
    try {
      final frame = await codec.getNextFrame();
      try {
        final png = await frame.image.toByteData(
          format: ui.ImageByteFormat.png,
        );
        if (png == null) throw const FormatException();
        if (mounted) {
          setState(
            () => _photo = png.buffer.asUint8List(
              png.offsetInBytes,
              png.lengthInBytes,
            ),
          );
        }
      } finally {
        frame.image.dispose();
      }
    } finally {
      codec.dispose();
    }
  }

  Future<void> _save() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await widget.library.saveProfile(_name.text, _photo);
      if (mounted) Navigator.pop(context);
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _error = context.l10n.profileSaveFailed;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.editProfile)),
      body: SafeArea(
        child: SettingsList(
          children: [
            SettingsSection(
              title: l10n.yourProfile,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Center(child: ProfileAvatar(photo: _photo, radius: 42)),
                      const SizedBox(height: 12),
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 8,
                        children: [
                          TextButton.icon(
                            onPressed: _busy ? null : _pickPhoto,
                            icon: const Icon(Icons.add_a_photo_outlined),
                            label: Text(
                              _photo == null ? l10n.addPhoto : l10n.changePhoto,
                            ),
                          ),
                          if (_photo != null)
                            TextButton(
                              onPressed: _busy
                                  ? null
                                  : () => setState(() => _photo = null),
                              child: Text(l10n.removePhoto),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _name,
                        enabled: !_busy,
                        maxLength: 32,
                        textCapitalization: TextCapitalization.words,
                        decoration: InputDecoration(
                          labelText: l10n.usernameLabel,
                        ),
                      ),
                      Text(l10n.profileLocalNotice),
                      if (_error case final error?)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Text(
                            error,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.error,
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                      FilledButton(
                        onPressed: _busy ? null : _save,
                        child: Text(l10n.saveProfile),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
