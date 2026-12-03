import 'dart:ui';

import 'package:equablocks/l10n/app_localizations_game_texts.dart';
import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/generated/app_localizations.dart';

/// The languages the game is translated into.
const List<Locale> supportedGameLocales = AppLocalizations.supportedLocales;

/// Used when none of the languages the player prefers is supported.
const Locale fallbackGameLocale = Locale('en');

/// The texts in the first supported language of [preferredLocales], which
/// are ordered by the preference of the player. Falls back to
/// [fallbackGameLocale].
GameTexts resolveGameTexts(List<Locale> preferredLocales) {
  final supportedLanguages = supportedGameLocales.map((l) => l.languageCode);
  final locale =
      preferredLocales
          .map((l) => Locale(l.languageCode))
          .where((l) => supportedLanguages.contains(l.languageCode))
          .firstOrNull ??
      fallbackGameLocale;
  return AppLocalizationsGameTexts(lookupAppLocalizations(locale));
}
