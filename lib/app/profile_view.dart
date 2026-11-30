import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import 'library_controller.dart';
import 'settings_section.dart';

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

class ProfileView extends StatefulWidget {
  const ProfileView({super.key, required this.library});

  final LibraryController library;

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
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
        setState(() => _error = 'Elige una imagen válida de hasta 12 MB.');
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
          _error = 'No se pudo guardar el perfil.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Perfil')),
    body: SafeArea(
      child: SettingsList(
        children: [
          SettingsSection(
            title: 'Tu perfil',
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
                            _photo == null ? 'Añadir foto' : 'Cambiar foto',
                          ),
                        ),
                        if (_photo != null)
                          TextButton(
                            onPressed: _busy
                                ? null
                                : () => setState(() => _photo = null),
                            child: const Text('Quitar foto'),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _name,
                      enabled: !_busy,
                      maxLength: 32,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(
                        labelText: 'Nombre de usuario',
                      ),
                    ),
                    const Text('Tu perfil se guarda en este dispositivo.'),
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
                      child: const Text('Guardar perfil'),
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
