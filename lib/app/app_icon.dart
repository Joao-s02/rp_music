import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum AppIcon {
  automatic('Automático'),
  original('Original'),
  christmas('Navidad'),
  monochrome('Monocromo');

  const AppIcon(this.label);
  final String label;

  static AppIcon fromName(Object? name) =>
      values.where((icon) => icon.name == name).firstOrNull ?? automatic;

  AppIcon resolve(DateTime date) {
    if (this != automatic) return this;
    return date.year == 2026 && date.month == DateTime.december
        ? christmas
        : original;
  }

  String get asset {
    final variant = switch (this) {
      christmas => 'christmas',
      monochrome => 'monochrome',
      _ => 'variant-a',
    };
    return 'assets/branding/rp-music-$variant.png';
  }
}

Future<void> setNativeAppIcon(AppIcon icon) =>
    const MethodChannel('rp_music/app_icon')
        .invokeMethod<void>('setAppIcon', icon.name);

class AppIconScope extends InheritedWidget {
  const AppIconScope({super.key, required this.icon, required super.child});

  final AppIcon icon;

  static AppIcon of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppIconScope>()?.icon ??
      AppIcon.original;

  @override
  bool updateShouldNotify(AppIconScope oldWidget) => oldWidget.icon != icon;
}

class AppIconSetting extends StatelessWidget {
  const AppIconSetting({
    super.key,
    required this.preference,
    required this.onChanged,
  });

  final AppIcon preference;
  final Future<void> Function(AppIcon) onChanged;

  Widget _preview(AppIcon icon) => ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: Image.asset(icon.asset, width: 42, height: 42, cacheWidth: 128),
  );

  Future<void> _choose(BuildContext context) async {
    final date = DateTime.now();
    final picked = await showModalBottomSheet<AppIcon>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        top: false,
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          children: [
            ListTile(
              title: Text(
                'Icono de la app',
                style: Theme.of(sheet).textTheme.titleMedium,
              ),
            ),
            for (final option in AppIcon.values)
              ListTile(
                leading: _preview(option.resolve(date)),
                title: Text(option.label),
                subtitle: option == AppIcon.automatic
                    ? Text('Icono actual: ${option.resolve(date).label}')
                    : null,
                selected: option == preference,
                trailing: option == preference
                    ? const Icon(Icons.check_rounded)
                    : null,
                onTap: () => Navigator.pop(sheet, option),
              ),
          ],
        ),
      ),
    );
    if (context.mounted && picked != null && picked != preference) {
      try {
        await onChanged(picked);
      } on Exception {
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo cambiar el icono.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => ListTile(
    leading: _preview(preference.resolve(DateTime.now())),
    title: const Text('Icono de la app'),
    subtitle: Text(preference.label),
    trailing: const Icon(Icons.chevron_right),
    onTap: () => _choose(context),
  );
}
