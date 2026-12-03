import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
  ];

  /// Shown when no further block fits into the grid.
  ///
  /// In de, this message translates to:
  /// **'Spiel vorbei!'**
  String get gameOver;

  /// Question of the dialog shown when the player presses the stop button during a game.
  ///
  /// In de, this message translates to:
  /// **'Spiel wirklich beenden?'**
  String get stopGameQuestion;

  /// Button that answers a question of a dialog with yes.
  ///
  /// In de, this message translates to:
  /// **'Ja'**
  String get yes;

  /// Button that answers a question of a dialog with no.
  ///
  /// In de, this message translates to:
  /// **'Nein'**
  String get no;

  /// Label above the score of the running game in the header.
  ///
  /// In de, this message translates to:
  /// **'Punkte'**
  String get scoreLabel;

  /// Label of the header box that previews the block coming next.
  ///
  /// In de, this message translates to:
  /// **'Nächster Stein'**
  String get nextBlockLabel;

  /// Title of the card on the welcome screen that starts the endless game.
  ///
  /// In de, this message translates to:
  /// **'Endlosspiel'**
  String get endlessTitle;

  /// Description of the endless game on its card on the welcome screen.
  ///
  /// In de, this message translates to:
  /// **'Löse Gleichungen, sammle Punkte und verbessere deinen persönlichen Highscore.'**
  String get endlessDescription;

  /// Button on the endless game card that starts the tutorial.
  ///
  /// In de, this message translates to:
  /// **'Tutorial'**
  String get tutorialButton;

  /// Label above the best score reached so far in a game mode.
  ///
  /// In de, this message translates to:
  /// **'Höchstpunktzahl'**
  String get highScoreLabel;

  /// Label next to the number of days in a row the player played a game mode, on the game mode card.
  ///
  /// In de, this message translates to:
  /// **'{days, plural, =1{Tag in Folge} other{Tage in Folge}}'**
  String streakLabel(int days);

  /// Link on the welcome screen to the licenses of the used fonts, music and sounds.
  ///
  /// In de, this message translates to:
  /// **'Lizenzen'**
  String get creditsLabel;

  /// Tutorial: first message, explains moving and putting down a block.
  ///
  /// In de, this message translates to:
  /// **'Willkommen! Du bewegst die Steine mit dem Finger. Ziehe den Stein neben die Aufgabe und tippe auf den Haken oben, um ihn abzulegen.'**
  String get tutorialWelcome;

  /// Tutorial: hint while the player moves the first block. The board shows 2+3 and the block =5.
  ///
  /// In de, this message translates to:
  /// **'Ziehe den Stein hinter die 3 und tippe auf den Haken.'**
  String get tutorialMoveHint;

  /// Tutorial: message that explains rotating a block.
  ///
  /// In de, this message translates to:
  /// **'Sehr gut! Manche Steine passen nur gedreht. Tippe einfach auf den Stein, dann dreht er sich.'**
  String get tutorialRotate;

  /// Tutorial: hint while the player rotates the block. The board shows 4+4.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf den Stein, um ihn zu drehen, und lege ihn hinter die 4.'**
  String get tutorialRotateHint;

  /// Tutorial: message that explains horizontal equations.
  ///
  /// In de, this message translates to:
  /// **'Das war eine horizontale Gleichung: Sie wird von links nach rechts gelesen und muss stimmen. Richtig gelöste Gleichungen verschwinden.'**
  String get tutorialHorizontal;

  /// Tutorial: message that explains vertical equations.
  ///
  /// In de, this message translates to:
  /// **'Gleichungen funktionieren auch vertikal, also von oben nach unten. Lege den Stein unter die Aufgabe.'**
  String get tutorialVertical;

  /// Tutorial: hint while the player builds a vertical equation.
  ///
  /// In de, this message translates to:
  /// **'Lege den Stein unter die 2, damit 6 - 2 = 4 entsteht.'**
  String get tutorialVerticalHint;

  /// Tutorial: message that explains points for more numbers.
  ///
  /// In de, this message translates to:
  /// **'Für jede gelöste Gleichung gibt es Punkte. Je mehr Zahlen in der Gleichung stehen, desto mehr Punkte bekommst du.'**
  String get tutorialPoints;

  /// Tutorial: hint while the player builds 1+2+3=6.
  ///
  /// In de, this message translates to:
  /// **'Lege den Stein hinter die 3: Mit vier Zahlen gibt es mehr Punkte.'**
  String get tutorialPointsHint;

  /// Tutorial: message that explains extra points for multi-digit numbers.
  ///
  /// In de, this message translates to:
  /// **'Noch mehr Punkte gibt es für mehrstellige Zahlen, zum Beispiel für 12 oder 15.'**
  String get tutorialMultiDigit;

  /// Tutorial: hint while the player builds 12+3=15.
  ///
  /// In de, this message translates to:
  /// **'Lege den Stein hinter die 3: Mehrstellige Zahlen zählen extra.'**
  String get tutorialMultiDigitHint;

  /// Tutorial: message after the player found the cannon power-up.
  ///
  /// In de, this message translates to:
  /// **'Glückwunsch, du hast eine Kanone gefunden! Powerups kannst du beim Lösen von Gleichungen finden.'**
  String get tutorialCannonFound;

  /// Tutorial: message that explains the cannon.
  ///
  /// In de, this message translates to:
  /// **'Die Kanone zerstört Steine, die schon im Feld liegen. Sie hat mehrere Schüsse, jeder Tipp ins Feld ist einer.'**
  String get tutorialCannonExplained;

  /// Tutorial: hint to activate the cannon in the footer.
  ///
  /// In de, this message translates to:
  /// **'Tippe unten auf die Kanone.'**
  String get tutorialCannonHint;

  /// Tutorial: hint to shoot the three blocks once the cannon is active.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf die drei Steine unten.'**
  String get tutorialCannonActiveHint;

  /// Tutorial: message after the player used the cannon.
  ///
  /// In de, this message translates to:
  /// **'Sehr gut! Im Spiel bleibt die Kanone aktiv, bis alle Schüsse verbraucht sind. Dann geht es normal weiter.'**
  String get tutorialCannonDone;

  /// Tutorial: last message. Explains the daily streak and how long the player has to play per day to keep it.
  ///
  /// In de, this message translates to:
  /// **'Geschafft! Jetzt kennst du alles, was du fürs Spielen brauchst. Spiele das Endlosspiel jeden Tag mindestens {minutes, plural, =1{1 Minute} other{{minutes} Minuten}}, dann wächst auf dem Startbildschirm dein Zähler „Tage in Folge“. Viel Spaß!'**
  String tutorialFinished(int minutes);

  /// Tutorial: button of a message that goes on to the next step.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get tutorialNext;

  /// Tutorial: button of the last message that leads back to the welcome screen.
  ///
  /// In de, this message translates to:
  /// **'Zurück zum Start'**
  String get tutorialBackToStart;

  /// Tutorial: hint after the player put a block down that solves nothing.
  ///
  /// In de, this message translates to:
  /// **'Das passt noch nicht. Versuche es noch einmal!'**
  String get tutorialRetry;

  /// Licenses page: where the font is used.
  ///
  /// In de, this message translates to:
  /// **'Schriftart des Spiels'**
  String get creditUsageFont;

  /// Licenses page: where the music is used.
  ///
  /// In de, this message translates to:
  /// **'Musik im Startbildschirm'**
  String get creditUsageWelcomeMusic;

  /// Licenses page: where the bell sound is used.
  ///
  /// In de, this message translates to:
  /// **'Klang bei gelöster Gleichung'**
  String get creditUsageSolvedSound;

  /// Licenses page: where the cork sound is used.
  ///
  /// In de, this message translates to:
  /// **'Klang bei platziertem Block'**
  String get creditUsagePlacedSound;

  /// Licenses page: where the gun sound is used.
  ///
  /// In de, this message translates to:
  /// **'Klang der Kanone'**
  String get creditUsageCannonSound;

  /// Licenses page: what was changed on an audio file.
  ///
  /// In de, this message translates to:
  /// **'Format in m4a konvertiert'**
  String get creditChangeConvertedToM4a;

  /// Licenses page: line naming the author of a work.
  ///
  /// In de, this message translates to:
  /// **'Urheber: {author}'**
  String creditAuthor(String author);

  /// Licenses page: line naming the license of a work and a link to its text.
  ///
  /// In de, this message translates to:
  /// **'Lizenz: {license} ({url})'**
  String creditLicense(String license, String url);

  /// Licenses page: line with the link to the page the work was taken from.
  ///
  /// In de, this message translates to:
  /// **'Quelle: {url}'**
  String creditSource(String url);

  /// Licenses page: line telling what was changed on a work.
  ///
  /// In de, this message translates to:
  /// **'Änderungen: {changes}'**
  String creditChanges(String changes);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
