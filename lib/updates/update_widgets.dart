import 'package:flutter/material.dart';

import 'update_controller.dart';
import '../themes/theme_library.dart';
import '../app/app_version.dart';
import '../app/settings_section.dart';

Future<void> showUpdateDialog(
  BuildContext context,
  UpdateController updates,
  Future<void> Function() beforeInstall,
) => showDialog<void>(
  context: context,
  builder: (context) => ListenableBuilder(
    listenable: updates,
    builder: (context, _) {
      final glass =
          Theme.of(context).extension<MusicAppearance>()?.isGlass == true;
      final content = SizedBox(
        width: 420,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (glass)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  color: Theme.of(context).colorScheme.onSurface
                      .withValues(alpha: .09),
                ),
                child: Row(
                  children: [
                    for (final (label, version) in [
                      ('Actual', appVersion),
                      ('Nueva', updates.available?.tag ?? ''),
                    ]) ...[
                      if (label == 'Nueva')
                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      Expanded(
                        child: Column(
                          children: [
                            Text(
                              label,
                              style: Theme.of(context).textTheme.labelMedium,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              version,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              )
            else ...[
              const Text('Versión actual: $appVersion'),
              Text(
                'Nueva versión: ${updates.available?.tag ?? ''}',
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
            if (updates.available case final release?) ...[
              Text(
                '${(release.size / (1024 * 1024)).toStringAsFixed(1)} MB · ${updates.android ? 'Android' : 'Windows'}',
              ),
              const SizedBox(height: 12),
              ExpansionTile(
                title: const Text('Novedades'),
                tilePadding: EdgeInsets.zero,
                children: [SelectableText(release.notes)],
              ),
            ],
            if (updates.downloading) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(value: updates.progress),
              Text('Descargando ${(updates.progress * 100).round()} %'),
            ],
            if (updates.message != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(updates.message!),
              ),
            const SizedBox(height: 12),
            Text(
              updates.manualAndroidUpdates
                  ? 'Descarga desde la página oficial y abre el APK en Archivos. No desinstales la app.'
                  : updates.exportAndroidApk
                  ? 'Puedes cancelar la descarga. Después podrás guardar el APK y abrirlo desde Archivos.'
                  : updates.android
                  ? 'La descarga se realiza aquí. Android te pedirá confirmar la instalación.'
                  : 'El ZIP se descarga aquí. Después deberás extraerlo y cerrar la versión anterior desde la bandeja.',
            ),
          ],
        ),
      );
      final actions = <Widget>[
        TextButton(
          onPressed: updates.installing ? null : () => Navigator.pop(context),
          child: Text(updates.downloading ? 'Cerrar' : 'Más tarde'),
        ),
        if (updates.downloading)
          FilledButton.tonalIcon(
            onPressed: updates.cancelDownload,
            icon: const Icon(Icons.close),
            label: const Text('Cancelar descarga'),
          )
        else
          FilledButton.icon(
            onPressed: updates.installing
                ? null
                : () async {
                    if (updates.manualAndroidUpdates) {
                      await updates.openRelease();
                    } else if (updates.downloaded == null) {
                      await updates.download();
                    } else if (updates.exportAndroidApk) {
                      await updates.saveApk();
                    } else if (updates.android) {
                      await beforeInstall();
                      await updates.install();
                    } else {
                      await updates.revealDownload();
                    }
                  },
            icon: Icon(
              updates.manualAndroidUpdates
                  ? Icons.open_in_browser
                  : updates.downloaded == null
                  ? Icons.download
                  : updates.android
                  ? Icons.install_mobile
                  : Icons.folder_open,
            ),
            label: Text(
              updates.manualAndroidUpdates
                  ? 'Descargar desde la web'
                  : updates.downloaded == null
                  ? 'Actualizar'
                  : updates.exportAndroidApk
                  ? 'Guardar APK'
                  : updates.android
                  ? 'Instalar actualización'
                  : 'Mostrar ZIP descargado',
            ),
          ),
      ];
      if (!glass) {
        return AlertDialog(
          icon: const Icon(Icons.system_update_outlined),
          title: const Text('Actualización disponible'),
          scrollable: true,
          content: content,
          actions: actions,
        );
      }
      return Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: GlassSurface(
            radius: 28,
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.system_update_rounded,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  'Actualización disponible',
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          content,
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...actions.reversed,
                ],
              ),
            ),
          ),
        ),
      );
    },
  ),
);

/// Presents one centered offer per successful check; postponing does not skip a version.
class UpdateNotice extends StatefulWidget {
  const UpdateNotice({
    super.key,
    required this.updates,
    required this.beforeInstall,
  });
  final UpdateController updates;
  final Future<void> Function() beforeInstall;
  @override
  State<UpdateNotice> createState() => _UpdateNoticeState();
}

class _UpdateNoticeState extends State<UpdateNotice> {
  int shown = -1;
  bool open = false;
  @override
  void initState() {
    super.initState();
    widget.updates.addListener(offer);
    offer();
  }

  void offer() {
    if (!mounted ||
        open ||
        widget.updates.available == null ||
        shown == widget.updates.noticeSerial) {
      return;
    }
    shown = widget.updates.noticeSerial;
    open = true;
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      if (!mounted) return;
      await showUpdateDialog(context, widget.updates, widget.beforeInstall);
      open = false;
    });
    WidgetsBinding.instance.scheduleFrame();
  }

  @override
  void dispose() {
    widget.updates.removeListener(offer);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class UpdateSettings extends StatelessWidget {
  const UpdateSettings({
    super.key,
    required this.updates,
    required this.beforeInstall,
  });
  final UpdateController updates;
  final Future<void> Function() beforeInstall;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: updates,
    builder: (context, _) => SettingsSection(
      title: 'Actualizaciones',
      children: [
        SwitchListTile(
          secondary: const SettingsIcon(Icons.schedule_outlined),
          title: const Text('Buscar al iniciar la app'),
          subtitle: const Text('Al abrir RP Music desde cero.'),
          value: updates.automatic,
          onChanged: updates.setAutomatic,
        ),
        SwitchListTile(
          secondary: const SettingsIcon(Icons.science_outlined),
          title: const Text('Incluir versiones de prueba'),
          value: updates.previews,
          onChanged: updates.downloading ? null : updates.setPreviews,
        ),
        ListTile(
          leading: const SettingsIcon(Icons.system_update_outlined),
          title: Text(
            updates.checking ? 'Consultando…' : 'Buscar actualizaciones',
          ),
          subtitle: updates.message == null ? null : Text(updates.message!),
          enabled: !updates.checking && !updates.downloading,
          onTap: updates.checking || updates.downloading
              ? null
              : () => updates.check(manual: true),
        ),
        if (updates.available case final release?)
          ListTile(
            leading: const SettingsIcon(Icons.download_outlined),
            title: const Text('Ver actualización'),
            subtitle: Text(
              updates.downloading
                  ? 'Descargando ${(updates.progress * 100).round()} %'
                  : release.tag,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showUpdateDialog(context, updates, beforeInstall),
          ),
      ],
    ),
  );
}
