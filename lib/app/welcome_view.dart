import 'package:flutter/material.dart';

import '../platform/android_notifications.dart';
import 'library_controller.dart';
import 'app_icon.dart';

class WelcomeView extends StatefulWidget {
  const WelcomeView({super.key, required this.library, this.notifications});

  final LibraryController library;
  final AndroidNotifications? notifications;

  @override
  State<WelcomeView> createState() => _WelcomeViewState();
}

class _WelcomeViewState extends State<WelcomeView> {
  final _scroll = ScrollController();
  int _step = 0;
  bool _requesting = false;
  bool _finishing = false;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _goTo(int step) {
    if (_scroll.hasClients) _scroll.jumpTo(0);
    setState(() => _step = step);
  }

  Future<void> _requestNotifications() async {
    setState(() => _requesting = true);
    try {
      await widget.notifications!.request();
    } finally {
      if (mounted) setState(() => _requesting = false);
    }
  }

  Future<void> _finish() async {
    setState(() => _finishing = true);
    try {
      await widget.library.completeWelcome();
    } finally {
      if (mounted) setState(() => _finishing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final library = widget.library;
    final notifications = widget.notifications;
    final steps = [
      (
        title: 'Tu música, a tu manera',
        description: 'Escucha tus archivos en RP Music sin cuenta ni conexión.',
        icon: Icons.headphones_rounded,
      ),
      (
        title: 'Elige dónde buscar música',
        description: 'Elige una carpeta de música o busca el audio compatible del dispositivo.',
        icon: Icons.folder_open_rounded,
      ),
      if (notifications != null)
        (
          title: 'Controles a mano',
          description: 'Activa las notificaciones de reproducción para acceder a los controles desde Android. Puedes decidirlo después en Ajustes.',
          icon: Icons.notifications_outlined,
        ),
      (
        title: 'Dale al play',
        description: 'Toca una canción en Biblioteca y abre el reproductor desde la barra inferior. Desde ahí puedes ver la cola, seguir la letra o ajustar el sonido.',
        icon: Icons.play_circle_outline_rounded,
      ),
    ];
    final current = steps[_step];
    final last = _step == steps.length - 1;
    final busy =
        library.choosing || library.scanning || _requesting || _finishing;
    return PopScope(
      canPop: _step == 0 && !busy,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !busy && _step > 0) _goTo(_step - 1);
      },
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 490),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      controller: _scroll,
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 12),
                      child: AnimatedSwitcher(
                        duration: MediaQuery.disableAnimationsOf(context)
                            ? Duration.zero
                            : const Duration(milliseconds: 200),
                        child: Column(
                          key: ValueKey(_step),
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              height: 156,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    colors.primaryContainer,
                                    colors.surfaceContainerLow,
                                    colors.secondaryContainer,
                                  ],
                                ),
                              ),
                              child: Center(
                                child: _step == 0
                                    ? ClipRRect(
                                        borderRadius: BorderRadius.circular(25),
                                        child: Image.asset(
                                          AppIconScope.of(context).asset,
                                          width: 94,
                                          height: 94,
                                          cacheWidth: 282,
                                        ),
                                      )
                                    : Icon(
                                        current.icon,
                                        size: 68,
                                        color: colors.primary,
                                      ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              current.title,
                              style: theme.textTheme.headlineMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              current.description,
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            if (_step == 1) ...[
                              const SizedBox(height: 16),
                              FilledButton.tonalIcon(
                                onPressed: busy ? null : library.chooseRoot,
                                icon: const Icon(Icons.folder_open_outlined),
                                label: Text(
                                  library.root == null
                                      ? 'Elegir carpeta'
                                      : 'Cambiar carpeta',
                                ),
                              ),
                              OutlinedButton.icon(
                                onPressed: busy
                                    ? null
                                    : library.useDeviceLibrary,
                                icon: const Icon(Icons.library_music_outlined),
                                label: const Text('Escanear dispositivo'),
                              ),
                              if (library.choosing || library.scanning)
                                const LinearProgressIndicator()
                              else if (library.hasLibrary)
                                Text(
                                  'Biblioteca lista · ${library.tracks.length} canciones',
                                ),
                              if (library.message case final message?)
                                Text(message),
                            ],
                            if (notifications != null && _step == 2) ...[
                              const SizedBox(height: 16),
                              ListenableBuilder(
                                listenable: notifications,
                                builder: (_, _) => FilledButton.tonalIcon(
                                  onPressed:
                                      busy || notifications.enabled == true
                                      ? null
                                      : _requestNotifications,
                                  icon: Icon(
                                    notifications.enabled == true
                                        ? Icons.check_rounded
                                        : Icons.notifications_outlined,
                                  ),
                                  label: Text(
                                    notifications.enabled == true
                                        ? 'Notificaciones activadas'
                                        : 'Permitir notificaciones',
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 6, 24, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Semantics(
                          label: 'Paso ${_step + 1} de ${steps.length}',
                          child: ExcludeSemantics(
                            child: Row(
                              children: [
                                for (
                                  var index = 0;
                                  index < steps.length;
                                  index++
                                ) ...[
                                  if (index > 0) const SizedBox(width: 6),
                                  Expanded(
                                    child: Container(
                                      height: 4,
                                      decoration: BoxDecoration(
                                        color: index <= _step
                                            ? colors.primary
                                            : colors.surfaceContainerHighest,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        FilledButton(
                          onPressed: busy
                              ? null
                              : last
                              ? _finish
                              : () => _goTo(_step + 1),
                          child: Text(
                            last
                                ? 'Abrir biblioteca'
                                : _step == 1 && !library.hasLibrary
                                ? 'Elegir más tarde'
                                : 'Continuar',
                          ),
                        ),
                        if (_step > 0)
                          TextButton(
                            onPressed: busy ? null : () => _goTo(_step - 1),
                            child: const Text('Atrás'),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
