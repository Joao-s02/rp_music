import 'package:flutter/material.dart';

import '../themes/theme_library.dart';

Iterable<String> settingsLabels(Iterable<Widget> widgets) sync* {
  for (final widget in widgets) {
    switch (widget) {
      case SettingsSection():
        yield widget.title;
        yield* settingsLabels(widget.children);
      case SettingsChoice<Object>():
        yield widget.title;
        yield* widget.options.values;
      case ListTile(title: Text(:final data)) ||
          SwitchListTile(title: Text(:final data)):
        if (data != null) yield data;
    }
  }
}

class SearchableSettings extends StatefulWidget {
  const SearchableSettings({super.key, required this.builder});
  final List<Widget> Function(bool Function(String) matches) builder;
  @override
  State<SearchableSettings> createState() => _SearchableSettingsState();
}

class _SearchableSettingsState extends State<SearchableSettings> {
  final query = TextEditingController();
  bool editing = false;
  @override
  void dispose() {
    query.dispose();
    super.dispose();
  }

  String normalize(String value) => value
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ü', 'u');
  @override
  Widget build(BuildContext context) {
    final words = normalize(query.text.trim()).split(RegExp(r'\s+'));
    final results = widget
        .builder((text) => words.every(normalize(text).contains))
        .where((item) => item is! SettingsSection || item.children.isNotEmpty)
        .toList();
    return SettingsList(
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          // Avoid allocating an editable text connection on every visit.
          child: !editing
              ? Semantics(
                  button: true,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => setState(() => editing = true),
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search_rounded),
                      ),
                      child: Text(
                        'Buscar en ajustes',
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                )
              : TextField(
                  autofocus: true,
                  controller: query,
                  onChanged: (_) => setState(() {}),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Buscar en ajustes',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: query.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Limpiar búsqueda',
                            icon: const Icon(Icons.close),
                            onPressed: () => setState(query.clear),
                          ),
                  ),
                ),
        ),
        if (results.isEmpty)
          const Center(child: Text('No se encontraron ajustes')),
        ...results,
      ],
    );
  }
}

class SettingsList extends StatelessWidget {
  const SettingsList({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 640),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: children,
      ),
    ),
  );
}

class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    required this.title,
    this.overview = false,
    required this.children,
  });

  final String title;
  final bool overview;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!(overview &&
              theme.extension<MusicAppearance>()?.isGlass == true))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: Semantics(
                header: true,
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                  ),
                ),
              ),
            ),
          Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                for (var i = 0; i < children.length; i++) ...[
                  if (i > 0)
                    Divider(
                      height: 1,
                      indent: 60,
                      endIndent: 16,
                      color: theme.colorScheme.outlineVariant.withValues(
                        alpha: 0.45,
                      ),
                    ),
                  children[i],
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SettingsIcon extends StatelessWidget {
  const SettingsIcon(this.icon, {super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    if (Theme.of(context).extension<MusicAppearance>()?.isGlass == true) {
      final (glyph, tint) = switch (icon) {
        Icons.palette_outlined => (
          Icons.brush_outlined,
          const Color(0xffbd78cc),
        ),
        Icons.headphones_outlined => (
          Icons.play_circle_outline_rounded,
          const Color(0xff9498e4),
        ),
        Icons.library_music_outlined => (
          Icons.queue_music_rounded,
          const Color(0xff63b8ed),
        ),
        Icons.backup_outlined => (
          Icons.history_rounded,
          const Color(0xff59b8aa),
        ),
        Icons.play_circle_outline => (
          Icons.headphones_rounded,
          const Color(0xff8eabe5),
        ),
        Icons.widgets_outlined => (
          Icons.grid_view_rounded,
          const Color(0xff69b9b6),
        ),
        Icons.info_outline => (
          Icons.info_outline_rounded,
          colors.onSurfaceVariant,
        ),
        _ => (icon, colors.primary),
      };
      return SizedBox.square(
        dimension: 32,
        child: Icon(
          glyph,
          size: 24,
          color: Theme.of(context).brightness == Brightness.light
              ? Color.lerp(tint, Colors.black, .28)
              : tint,
        ),
      );
    }
    return Icon(icon, size: 24, color: colors.onSurfaceVariant);
  }
}

class SettingsChoice<T extends Object> extends StatelessWidget {
  const SettingsChoice({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    required this.options,
    this.preview,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final T value;
  final Widget Function(T)? preview;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;

  Future<void> _open(BuildContext context) async {
    final picked = await showModalBottomSheet<T>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                title: Semantics(
                  header: true,
                  child: Text(
                    title,
                    style: Theme.of(sheet).textTheme.titleMedium,
                  ),
                ),
              ),
              for (final option in options.entries)
                ListTile(
                  leading: preview?.call(option.key),
                  title: Text(option.value),
                  selected: option.key == value,
                  trailing: option.key == value
                      ? const Icon(Icons.check_rounded)
                      : null,
                  onTap: () => Navigator.pop(sheet, option.key),
                ),
            ],
          ),
        ),
      ),
    );
    if (context.mounted && picked != null && picked != value) {
      onChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) => ListTile(
    leading: preview?.call(value) ?? SettingsIcon(icon),
    title: Text(title),
    subtitle: Text(options[value]!),
    trailing: const Icon(Icons.expand_more_rounded),
    onTap: () => _open(context),
  );
}
