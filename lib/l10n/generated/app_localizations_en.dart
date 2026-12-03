// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get gameOver => 'Game over!';

  @override
  String get stopGameQuestion => 'Really quit the game?';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get scoreLabel => 'Score';

  @override
  String get nextBlockLabel => 'Next block';

  @override
  String get endlessTitle => 'Endless';

  @override
  String get endlessDescription =>
      'Solve equations, collect points and beat your personal high score.';

  @override
  String get tutorialButton => 'Tutorial';

  @override
  String get highScoreLabel => 'High score';

  @override
  String streakLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'days in a row',
      one: 'day in a row',
    );
    return '$_temp0';
  }

  @override
  String get creditsLabel => 'Licenses';

  @override
  String get tutorialWelcome =>
      'Welcome! You move the blocks with your finger. Drag the block next to the equation and tap the check mark at the top to put it down.';

  @override
  String get tutorialMoveHint =>
      'Drag the block behind the 3 and tap the check mark.';

  @override
  String get tutorialRotate =>
      'Very good! Some blocks only fit when rotated. Just tap the block to rotate it.';

  @override
  String get tutorialRotateHint =>
      'Tap the block to rotate it, then put it behind the 4.';

  @override
  String get tutorialHorizontal =>
      'That was a horizontal equation: it is read from left to right and has to be correct. Correctly solved equations disappear.';

  @override
  String get tutorialVertical =>
      'Equations also work vertically, from top to bottom. Put the block below the equation.';

  @override
  String get tutorialVerticalHint =>
      'Put the block below the 2 to make 6 - 2 = 4.';

  @override
  String get tutorialPoints =>
      'Every solved equation earns points. The more numbers an equation has, the more points you get.';

  @override
  String get tutorialPointsHint =>
      'Put the block behind the 3: four numbers earn more points.';

  @override
  String get tutorialMultiDigit =>
      'Multi-digit numbers like 12 or 15 earn even more points.';

  @override
  String get tutorialMultiDigitHint =>
      'Put the block behind the 3: multi-digit numbers count extra.';

  @override
  String get tutorialCannonFound =>
      'Congratulations, you found a cannon! You can find power-ups while solving equations.';

  @override
  String get tutorialCannonExplained =>
      'The cannon destroys blocks that are already in the field. It has several shots, every tap into the field is one.';

  @override
  String get tutorialCannonHint => 'Tap the cannon at the bottom.';

  @override
  String get tutorialCannonActiveHint => 'Tap the three blocks at the bottom.';

  @override
  String get tutorialCannonDone =>
      'Very good! In the game the cannon stays active until all shots are used up. Then the game goes on as usual.';

  @override
  String tutorialFinished(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes',
      one: '1 minute',
    );
    return 'Done! Now you know everything you need to play. Play the endless game at least $_temp0 every day to grow your \"days in a row\" counter on the start screen. Have fun!';
  }

  @override
  String get tutorialNext => 'Next';

  @override
  String get tutorialBackToStart => 'Back to start';

  @override
  String get tutorialRetry => 'That doesn\'t fit yet. Try again!';

  @override
  String get creditUsageFont => 'Font of the game';

  @override
  String get creditUsageWelcomeMusic => 'Music on the welcome screen';

  @override
  String get creditUsageSolvedSound => 'Sound of a solved equation';

  @override
  String get creditUsagePlacedSound => 'Sound of a placed block';

  @override
  String get creditUsageCannonSound => 'Sound of the cannon';

  @override
  String get creditChangeConvertedToM4a => 'Converted to m4a format';

  @override
  String creditAuthor(String author) {
    return 'Author: $author';
  }

  @override
  String creditLicense(String license, String url) {
    return 'License: $license ($url)';
  }

  @override
  String creditSource(String url) {
    return 'Source: $url';
  }

  @override
  String creditChanges(String changes) {
    return 'Changes: $changes';
  }
}
