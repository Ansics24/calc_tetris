import 'package:equablocks/l10n/game_texts.dart';
import 'package:equablocks/l10n/generated/app_localizations.dart';
import 'package:intl/intl.dart';

/// Serves [GameTexts] from the localizations generated out of the ARB files.
class AppLocalizationsGameTexts implements GameTexts {
  final AppLocalizations _localizations;
  late final NumberFormat _numberFormat = NumberFormat.decimalPattern(
    _localizations.localeName,
  );

  AppLocalizationsGameTexts(this._localizations);

  @override
  String get gameOver => _localizations.gameOver;

  @override
  String get stopGameQuestion => _localizations.stopGameQuestion;

  @override
  String get yes => _localizations.yes;

  @override
  String get no => _localizations.no;

  @override
  String get scoreLabel => _localizations.scoreLabel;

  @override
  String get nextBlockLabel => _localizations.nextBlockLabel;

  @override
  String get endlessTitle => _localizations.endlessTitle;

  @override
  String get endlessDescription => _localizations.endlessDescription;

  @override
  String get tutorialButton => _localizations.tutorialButton;

  @override
  String get highScoreLabel => _localizations.highScoreLabel;

  @override
  String streakLabel(int days) => _localizations.streakLabel(days);

  @override
  String get creditsLabel => _localizations.creditsLabel;

  @override
  String get tutorialWelcome => _localizations.tutorialWelcome;

  @override
  String get tutorialMoveHint => _localizations.tutorialMoveHint;

  @override
  String get tutorialRotate => _localizations.tutorialRotate;

  @override
  String get tutorialRotateHint => _localizations.tutorialRotateHint;

  @override
  String get tutorialHorizontal => _localizations.tutorialHorizontal;

  @override
  String get tutorialVertical => _localizations.tutorialVertical;

  @override
  String get tutorialVerticalHint => _localizations.tutorialVerticalHint;

  @override
  String get tutorialPoints => _localizations.tutorialPoints;

  @override
  String get tutorialPointsHint => _localizations.tutorialPointsHint;

  @override
  String get tutorialMultiDigit => _localizations.tutorialMultiDigit;

  @override
  String get tutorialMultiDigitHint => _localizations.tutorialMultiDigitHint;

  @override
  String get tutorialCannonFound => _localizations.tutorialCannonFound;

  @override
  String get tutorialCannonExplained => _localizations.tutorialCannonExplained;

  @override
  String get tutorialCannonHint => _localizations.tutorialCannonHint;

  @override
  String get tutorialCannonActiveHint =>
      _localizations.tutorialCannonActiveHint;

  @override
  String get tutorialCannonDone => _localizations.tutorialCannonDone;

  @override
  String tutorialFinished(int minutes) =>
      _localizations.tutorialFinished(minutes);

  @override
  String get tutorialNext => _localizations.tutorialNext;

  @override
  String get tutorialBackToStart => _localizations.tutorialBackToStart;

  @override
  String get tutorialRetry => _localizations.tutorialRetry;

  @override
  String get creditUsageFont => _localizations.creditUsageFont;

  @override
  String get creditUsageWelcomeMusic => _localizations.creditUsageWelcomeMusic;

  @override
  String get creditUsageSolvedSound => _localizations.creditUsageSolvedSound;

  @override
  String get creditUsagePlacedSound => _localizations.creditUsagePlacedSound;

  @override
  String get creditUsageCannonSound => _localizations.creditUsageCannonSound;

  @override
  String get creditChangeConvertedToM4a =>
      _localizations.creditChangeConvertedToM4a;

  @override
  String creditAuthor(String author) => _localizations.creditAuthor(author);

  @override
  String creditLicense(String license, String url) =>
      _localizations.creditLicense(license, url);

  @override
  String creditSource(String url) => _localizations.creditSource(url);

  @override
  String creditChanges(String changes) => _localizations.creditChanges(changes);

  @override
  String formatNumber(int value) => _numberFormat.format(value);
}
