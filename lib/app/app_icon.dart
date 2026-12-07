import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';

enum AppIcon {
  automatic('Automático'),
  original('Original'),
  christmas('Navidad'),
  monochrome('Monocromo');

  const AppIcon(this.label);
  final String label;

  String localizedLabel(AppLocalizations l10n) => switch (this) {
    AppIcon.automatic => l10n.appIconAuto,
    AppIcon.original => l10n.appIconOriginal,
    AppIcon.christmas => l10n.appIconChristmas,
    AppIcon.monochrome => l10n.appIconMonochrome,
  };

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
    final l10n = context.l10n;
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
                l10n.appIcon,
                style: Theme.of(sheet).textTheme.titleMedium,
              ),
            ),
            for (final option in AppIcon.values)
              ListTile(
                leading: _preview(option.resolve(date)),
                title: Text(option.localizedLabel(l10n)),
                subtitle: option == AppIcon.automatic
                    ? Text(
                        l10n.currentIcon(
                          option.resolve(date).localizedLabel(l10n),
                        ),
                      )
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
          SnackBar(content: Text(l10n.appIconChangeFailed)),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListTile(
      leading: _preview(preference.resolve(DateTime.now())),
      title: Text(l10n.appIcon),
      subtitle: Text(preference.localizedLabel(l10n)),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _choose(context),
    );
  }
}
