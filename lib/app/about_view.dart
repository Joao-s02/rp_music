import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_version.dart';

enum _ProjectLink {
  profile('https://github.com/Joao-s02'),
  source('https://github.com/Joao-s02/rp_music'),
  issues('https://github.com/Joao-s02/rp_music/issues');

  const _ProjectLink(this.url);
  final String url;
}

class AboutView extends StatelessWidget {
  const AboutView({super.key});

  static const _system = MethodChannel('rp_music/system');
  static const _logo = 'assets/branding/rp-music-variant-a.png';

  Future<void> _open(BuildContext context, _ProjectLink link) async {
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
                child: Image.asset(_logo, width: 80, height: 80),
              ),
              const SizedBox(height: 12),
              Text('RP Music', style: theme.textTheme.headlineSmall),
              const SizedBox(height: 4),
              const Text('Versión $appVersion · Beta'),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: Text('Desarrollo', style: theme.textTheme.titleMedium),
        ),
        Card(
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: theme.colorScheme.primaryContainer,
              foregroundColor: theme.colorScheme.onPrimaryContainer,
              child: ClipOval(
                child: Image.asset(
                  'assets/branding/developer-avatar.png',
                  width: 40,
                  height: 40,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const Text('J'),
                ),
              ),
            ),
            title: const Text('@Joao-s02'),
            subtitle: const Text('Creador y desarrollador'),
            trailing: const Icon(Icons.open_in_new, size: 18),
            onTap: () => _open(context, _ProjectLink.profile),
          ),
        ),
        const SizedBox(height: 12),
        ListTile(
          leading: const Icon(Icons.code_rounded),
          title: const Text('Código fuente'),
          trailing: const Icon(Icons.open_in_new, size: 18),
          onTap: () => _open(context, _ProjectLink.source),
        ),
        ListTile(
          leading: const Icon(Icons.bug_report_outlined),
          title: const Text('Reportar un problema'),
          trailing: const Icon(Icons.open_in_new, size: 18),
          onTap: () => _open(context, _ProjectLink.issues),
        ),
        ListTile(
          leading: const Icon(Icons.description_outlined),
          title: const Text('Licencias'),
          subtitle: const Text('GPL-3.0-or-later y avisos de terceros'),
          onTap: () => Navigator.of(context).push<void>(
            MaterialPageRoute(
              builder: (context) => Scaffold(
                appBar: AppBar(title: const Text('Licencias')),
                body: SafeArea(
                  child: ListView(
                    children: [
                      for (final (title, file) in [
                        ('Licencia de RP Music', 'LICENSE'),
                        ('Avisos de terceros', 'THIRD_PARTY_NOTICES.md'),
                      ])
                        ListTile(
                          title: Text(title),
                          onTap: () => showDialog<void>(
                            context: context,
                            builder: (_) => AlertDialog(
                              title: Text(title),
                              scrollable: true,
                              content: FutureBuilder<String>(
                                future: rootBundle.loadString(file),
                                builder: (_, snapshot) => snapshot.hasError
                                    ? const Text(
                                        'No se pudo leer el documento.',
                                      )
                                    : SelectableText(
                                        snapshot.data ?? 'Cargando…',
                                      ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
