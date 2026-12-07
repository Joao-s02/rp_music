import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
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
        SnackBar(content: Text(context.l10n.aboutGithubLinkFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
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
              Text(l10n.appName, style: theme.textTheme.headlineSmall),
              const SizedBox(height: 4),
              Text(l10n.aboutVersionBeta(appVersion)),
            ],
          ),
        ),
        SettingsSection(
          title: l10n.aboutDevelopment,
          children: [
            for (final (link, role, avatar) in [
              (
                _ProjectLink.profile,
                l10n.aboutCreatorDeveloper,
                'developer-avatar.jpg',
              ),
              (
                _ProjectLink.santander,
                l10n.aboutAndroidTester,
                'santander2023-avatar.jpg',
              ),
              (
                _ProjectLink.jhon,
                l10n.aboutAndroidTester,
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
          title: l10n.aboutLinks,
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.code_rounded),
              title: Text(l10n.aboutSourceCode),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => _open(context, _ProjectLink.source),
            ),
            ListTile(
              leading: const SettingsIcon(Icons.bug_report_outlined),
              title: Text(l10n.aboutReportIssue),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => _open(context, _ProjectLink.issues),
            ),
          ],
        ),
        SettingsSection(
          title: l10n.aboutLicenses,
          children: [
            ListTile(
              leading: const SettingsIcon(Icons.description_outlined),
              title: Text(l10n.aboutLicenseAndNotices),
              trailing: const Icon(Icons.chevron_right),
              subtitle: Text(l10n.aboutLicenseSubtitle),
              onTap: () => Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (context) => Scaffold(
                    appBar: AppBar(title: Text(l10n.aboutLicenses)),
                    body: SafeArea(
                      child: SettingsList(
                        children: [
                          SettingsSection(
                            title: l10n.aboutDocuments,
                            children: [
                              for (final (title, file) in [
                                (l10n.aboutRpMusicLicense, 'LICENSE'),
                                (
                                  l10n.aboutThirdPartyNotices,
                                  'THIRD_PARTY_NOTICES.md',
                                ),
                                if (Platform.isAndroid)
                                  (
                                    l10n.aboutAndroidComponents,
                                    'android/app/src/main/assets/licenses/ANDROID-THIRD-PARTY-NOTICES.md',
                                  ),
                                if (Platform.isWindows)
                                  (
                                    l10n.aboutWindowsAudio,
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
                                title: Text(l10n.aboutLibrariesAndResources),
                                subtitle: Text(l10n.aboutLicensesByComponent),
                                trailing: const Icon(Icons.chevron_right),
                                onTap: () => showLicensePage(
                                  context: context,
                                  applicationName: l10n.appName,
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
