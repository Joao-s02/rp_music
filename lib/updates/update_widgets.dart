import 'package:flutter/material.dart';

import 'update_controller.dart';
import '../themes/theme_library.dart';
import '../app/app_version.dart';
import '../app/settings_section.dart';
import '../l10n/l10n.dart';

Future<void> showUpdateDialog(
  BuildContext context,
  UpdateController updates,
  Future<void> Function() beforeInstall,
) => showDialog<void>(
  context: context,
  builder: (context) => ListenableBuilder(
    listenable: updates,
    builder: (context, _) {
      final l10n = context.l10n;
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
                    for (final (isNew, label, version) in [
                      (false, l10n.updateCurrent, appVersion),
                      (true, l10n.updateNew, updates.available?.tag ?? ''),
                    ]) ...[
                      if (isNew)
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
              Text(l10n.updateCurrentVersionLabel(appVersion)),
              Text(
                l10n.updateNewVersionLabel(updates.available?.tag ?? ''),
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
            if (updates.available case final release?) ...[
              Text(
                '${(release.size / (1024 * 1024)).toStringAsFixed(1)} MB · ${updates.android ? 'Android' : 'Windows'}',
              ),
              const SizedBox(height: 12),
              ExpansionTile(
                title: Text(l10n.updateWhatsNew),
                tilePadding: EdgeInsets.zero,
                children: [SelectableText(release.notes)],
              ),
            ],
            if (updates.downloading) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(value: updates.progress),
              Text(
                l10n.updateDownloadingPercent((updates.progress * 100).round()),
              ),
            ],
            if (updates.message != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(updates.message!),
              ),
            const SizedBox(height: 12),
            Text(
              updates.manualAndroidUpdates
                  ? l10n.updateManualAndroidHint
                  : updates.exportAndroidApk
                  ? l10n.updateExportAndroidHint
                  : updates.android
                  ? l10n.updateAutoAndroidHint
                  : l10n.updateWindowsHint,
            ),
          ],
        ),
      );
      final actions = <Widget>[
        TextButton(
          onPressed: updates.installing ? null : () => Navigator.pop(context),
          child: Text(updates.downloading ? l10n.close : l10n.updateLater),
        ),
        if (updates.downloading)
          FilledButton.tonalIcon(
            onPressed: updates.cancelDownload,
            icon: const Icon(Icons.close),
            label: Text(l10n.updateCancelDownload),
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
                  ? l10n.updateDownloadFromWeb
                  : updates.downloaded == null
                  ? l10n.updateAction
                  : updates.exportAndroidApk
                  ? l10n.updateSaveApk
                  : updates.android
                  ? l10n.updateInstallAction
                  : l10n.updateShowZip,
            ),
          ),
      ];
      if (!glass) {
        return AlertDialog(
          icon: const Icon(Icons.system_update_outlined),
          title: Text(l10n.updateAvailableTitle),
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
                                  l10n.updateAvailableTitle,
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
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: updates,
      builder: (context, _) => SettingsSection(
        title: l10n.updatesSection,
        children: [
          SwitchListTile(
            secondary: const SettingsIcon(Icons.schedule_outlined),
            title: Text(l10n.updateCheckOnStart),
            subtitle: Text(l10n.updateCheckOnStartSubtitle),
            value: updates.automatic,
            onChanged: updates.setAutomatic,
          ),
          SwitchListTile(
            secondary: const SettingsIcon(Icons.science_outlined),
            title: Text(l10n.updateIncludePreviews),
            value: updates.previews,
            onChanged: updates.downloading ? null : updates.setPreviews,
          ),
          ListTile(
            leading: const SettingsIcon(Icons.system_update_outlined),
            title: Text(
              updates.checking ? l10n.updateChecking : l10n.updateCheckNow,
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
              title: Text(l10n.updateViewAction),
              subtitle: Text(
                updates.downloading
                    ? l10n.updateDownloadingPercent(
                        (updates.progress * 100).round(),
                      )
                    : release.tag,
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showUpdateDialog(context, updates, beforeInstall),
            ),
        ],
      ),
    );
  }
}
