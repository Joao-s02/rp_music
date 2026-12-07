import 'package:flutter/widgets.dart';

import 'generated/app_localizations.dart';

export 'generated/app_localizations.dart';

const supportedLanguageCodes = [
  '',
  'es',
  'en',
  'pt',
  'fr',
  'de',
  'it',
  'ru',
  'ja',
];

const _languageAutonyms = <String, String>{
  'es': 'Español',
  'en': 'English',
  'pt': 'Português',
  'fr': 'Français',
  'de': 'Deutsch',
  'it': 'Italiano',
  'ru': 'Русский',
  'ja': '日本語',
};

Map<String, String> languageOptions(AppLocalizations l10n) => {
  '': l10n.languageSystem,
  ..._languageAutonyms,
};

extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale('es'));
}
