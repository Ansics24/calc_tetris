/// All texts the player can see, in the language of the device.
///
/// Components get them through [HasGameTexts] instead of passing them around.
abstract interface class GameTexts {
  /// Shown when no further block fits into the grid.
  String get gameOver;

  /// Asks whether the running game should really be ended.
  String get stopGameQuestion;

  /// Answers a question of a dialog with yes.
  String get yes;

  /// Answers a question of a dialog with no.
  String get no;

  /// Label above the score of the running game.
  String get scoreLabel;

  /// Label of the preview of the block coming next.
  String get nextBlockLabel;

  /// Title of the endless game mode.
  String get endlessTitle;

  /// Describes the endless game mode.
  String get endlessDescription;

  /// Starts the tutorial.
  String get tutorialButton;

  /// Label above the best score reached so far.
  String get highScoreLabel;

  /// Label next to the number of [days] in a row a game mode was played.
  String streakLabel(int days);

  /// Leads to the licenses of the used fonts, music and sounds.
  String get creditsLabel;

  // Tutorial
  String get tutorialWelcome;
  String get tutorialMoveHint;
  String get tutorialRotate;
  String get tutorialRotateHint;
  String get tutorialHorizontal;
  String get tutorialVertical;
  String get tutorialVerticalHint;
  String get tutorialPoints;
  String get tutorialPointsHint;
  String get tutorialMultiDigit;
  String get tutorialMultiDigitHint;
  String get tutorialCannonFound;
  String get tutorialCannonExplained;
  String get tutorialCannonHint;
  String get tutorialCannonActiveHint;
  String get tutorialCannonDone;

  /// Explains the daily streak; [minutes] is the play time needed per day.
  String tutorialFinished(int minutes);
  String get tutorialNext;
  String get tutorialBackToStart;
  String get tutorialRetry;

  // Licenses page
  String get creditUsageFont;
  String get creditUsageWelcomeMusic;
  String get creditUsageSolvedSound;
  String get creditUsagePlacedSound;
  String get creditUsageCannonSound;
  String get creditChangeConvertedToM4a;
  String creditAuthor(String author);
  String creditLicense(String license, String url);
  String creditSource(String url);
  String creditChanges(String changes);

  /// Formats [value] with the thousands separator of the language.
  String formatNumber(int value);
}
