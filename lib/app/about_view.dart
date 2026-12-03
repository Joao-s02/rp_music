import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_version.dart';
import 'license_documents.dart';
import 'app_icon.dart';
import 'settings_section.dart';

enum _ProjectLink {
  profile('https://github.com/Joao-s02'),
  santander('https://github.com/Santander2023'),
  jhon('https://github.com/jhon-mvp25X'),
  source('https://github.com/Joao-s02/rp_music'),
  issues('https://github.com/Joao-s02/rp_music/issues');

  const _ProjectLink(this.url);
  final String url;
}

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  static const _system = MethodChannel('rp_music/system');

  static Future<void> openRepository(BuildContext context) =>
      _open(context, _ProjectLink.source);

  static Future<void> _open(BuildContext context, _ProjectLink link) async {
    try {
      if (Platform.isAndroid) {
        await _system.invokeMethod<void>('openProjectLink', {
          'destination': link.name,
        });
      } else if (Platform.isWindows) {
        final result = await Process.run('rundll32.exe', [
          'url.dll,FileProtocolHandler',
          link.url,
        ]);
        if (result.exitCode != 0) {
          throw StateError('No se pudo abrir el enlace');
        }
      }
    } catch (_) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No se pudo abrir el enlace de GitHub.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(22),
                child: Image.asset(
                  AppIconScope.of(context).asset,
                  width: 80,
                  height: 80,
                  cacheWidth: 240,
                ),
              ),
              const SizedBox(height: 12),
              Text('RP Music', style: theme.textTheme.headlineSmall),
              const SizedBox(height: 4),
              const Text('Versión $appVersion · Beta'),
            ],
          ),
        ),
        SettingsSection(
          title: 'Desarrollo',
          children: [
            for (final (link, role, avatar) in [
              (
                _ProjectLink.profile,
                'Creador y desarrollador',
                'developer-avatar.jpg',
              ),
              (
                _ProjectLink.santander,
                'Tester de Android',
                'santander2023-avatar.jpg',
              ),
              (
                _ProjectLink.jhon,
                'Tester de Android',
                'jhon-mvp25x-avatar.jpg',
              ),
            ])
              ListTile(
                leading: CircleAvatar(
                  backgroundColor: theme.colorScheme.primaryContainer,
                  foregroundColor: theme.colorScheme.onPrimaryContainer,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/branding/$avatar',
                      width: 40,
                      height: 40,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          Text(link.url.split('/').last[0].toUpperCase()),
                    ),
                  ),
                ),
                title: Text('@${link.url.split('/').last}'),
                subtitle: Text(role),
                trailing: const Icon(Icons.open_in_new, size: 18),
                onTap: () => _open(context, link),
              ),
          ],
        ),
        SettingsSection(
          title: 'Enlaces',
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.code_rounded),
              title: const Text('Código fuente'),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => _open(context, _ProjectLink.source),
            ),
            ListTile(
              leading: const SettingsIcon(Icons.bug_report_outlined),
              title: const Text('Reportar un problema'),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => _open(context, _ProjectLink.issues),
            ),
          ],
        ),
        SettingsSection(
          title: 'Licencias',
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.description_outlined),
              title: const Text('Licencia y avisos'),
              trailing: const Icon(Icons.chevron_right),
              subtitle: const Text('GPL-3.0-or-later y avisos de terceros'),
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(title: const Text('Licencias')),
                    body: SafeArea(
                      child: SettingsList(
                        children: [
                          SettingsSection(
                            title: 'Documentos',
                            children: [
                              for (final (title, file) in [
                                ('Licencia de RP Music', 'LICENSE'),
                                (
                                  'Avisos de terceros',
                                  'THIRD_PARTY_NOTICES.md',
                                ),
                                if (Platform.isAndroid)
                                  (
                                    'Componentes de Android',
                                    'android/app/src/main/assets/licenses/ANDROID-THIRD-PARTY-NOTICES.md',
                                  ),
                                if (Platform.isWindows)
                                  (
                                    'Audio de Windows',
                                    'third_party/windows_audio/NOTICE.md',
                                  ),
                              ])
                                ListTile(
                                  title: Text(title),
                                  trailing: const Icon(Icons.chevron_right),
                                  onTap: () => Navigator.of(context).push<void>(
                                    MaterialPageRoute(
                                      builder: (_) => LicenseDocument(
                                        title: title,
                                        asset: file,
                                      ),
                                    ),
                                  ),
                                ),
                              ListTile(
                                leading: const SettingsIcon(
                                  Icons.inventory_2_outlined,
                                ),
                                title: const Text('Bibliotecas y recursos'),
                                subtitle: const Text(
                                  'Licencias por componente',
                                ),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => showLicensePage(
                                  context: context,
                                  applicationName: 'RP Music',
                                  applicationVersion: appVersion,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
