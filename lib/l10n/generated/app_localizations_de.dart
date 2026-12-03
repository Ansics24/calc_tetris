// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get gameOver => 'Spiel vorbei!';

  @override
  String get stopGameQuestion => 'Spiel wirklich beenden?';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get scoreLabel => 'Punkte';

  @override
  String get nextBlockLabel => 'Nächster Stein';

  @override
  String get endlessTitle => 'Endlosspiel';

  @override
  String get endlessDescription =>
      'Löse Gleichungen, sammle Punkte und verbessere deinen persönlichen Highscore.';

  @override
  String get tutorialButton => 'Tutorial';

  @override
  String get highScoreLabel => 'Höchstpunktzahl';

  @override
  String streakLabel(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Tage in Folge',
      one: 'Tag in Folge',
    );
    return '$_temp0';
  }

  @override
  String get creditsLabel => 'Lizenzen';

  @override
  String get tutorialWelcome =>
      'Willkommen! Du bewegst die Steine mit dem Finger. Ziehe den Stein neben die Aufgabe und tippe auf den Haken oben, um ihn abzulegen.';

  @override
  String get tutorialMoveHint =>
      'Ziehe den Stein hinter die 3 und tippe auf den Haken.';

  @override
  String get tutorialRotate =>
      'Sehr gut! Manche Steine passen nur gedreht. Tippe einfach auf den Stein, dann dreht er sich.';

  @override
  String get tutorialRotateHint =>
      'Tippe auf den Stein, um ihn zu drehen, und lege ihn hinter die 4.';

  @override
  String get tutorialHorizontal =>
      'Das war eine horizontale Gleichung: Sie wird von links nach rechts gelesen und muss stimmen. Richtig gelöste Gleichungen verschwinden.';

  @override
  String get tutorialVertical =>
      'Gleichungen funktionieren auch vertikal, also von oben nach unten. Lege den Stein unter die Aufgabe.';

  @override
  String get tutorialVerticalHint =>
      'Lege den Stein unter die 2, damit 6 - 2 = 4 entsteht.';

  @override
  String get tutorialPoints =>
      'Für jede gelöste Gleichung gibt es Punkte. Je mehr Zahlen in der Gleichung stehen, desto mehr Punkte bekommst du.';

  @override
  String get tutorialPointsHint =>
      'Lege den Stein hinter die 3: Mit vier Zahlen gibt es mehr Punkte.';

  @override
  String get tutorialMultiDigit =>
      'Noch mehr Punkte gibt es für mehrstellige Zahlen, zum Beispiel für 12 oder 15.';

  @override
  String get tutorialMultiDigitHint =>
      'Lege den Stein hinter die 3: Mehrstellige Zahlen zählen extra.';

  @override
  String get tutorialCannonFound =>
      'Glückwunsch, du hast eine Kanone gefunden! Powerups kannst du beim Lösen von Gleichungen finden.';

  @override
  String get tutorialCannonExplained =>
      'Die Kanone zerstört Steine, die schon im Feld liegen. Sie hat mehrere Schüsse, jeder Tipp ins Feld ist einer.';

  @override
  String get tutorialCannonHint => 'Tippe unten auf die Kanone.';

  @override
  String get tutorialCannonActiveHint => 'Tippe auf die drei Steine unten.';

  @override
  String get tutorialCannonDone =>
      'Sehr gut! Im Spiel bleibt die Kanone aktiv, bis alle Schüsse verbraucht sind. Dann geht es normal weiter.';

  @override
  String tutorialFinished(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes Minuten',
      one: '1 Minute',
    );
    return 'Geschafft! Jetzt kennst du alles, was du fürs Spielen brauchst. Spiele das Endlosspiel jeden Tag mindestens $_temp0, dann wächst auf dem Startbildschirm dein Zähler „Tage in Folge“. Viel Spaß!';
  }

  @override
  String get tutorialNext => 'Weiter';

  @override
  String get tutorialBackToStart => 'Zurück zum Start';

  @override
  String get tutorialRetry => 'Das passt noch nicht. Versuche es noch einmal!';

  @override
  String get creditUsageFont => 'Schriftart des Spiels';

  @override
  String get creditUsageWelcomeMusic => 'Musik im Startbildschirm';

  @override
  String get creditUsageSolvedSound => 'Klang bei gelöster Gleichung';

  @override
  String get creditUsagePlacedSound => 'Klang bei platziertem Block';

  @override
  String get creditUsageCannonSound => 'Klang der Kanone';

  @override
  String get creditChangeConvertedToM4a => 'Format in m4a konvertiert';

  @override
  String creditAuthor(String author) {
    return 'Urheber: $author';
  }

  @override
  String creditLicense(String license, String url) {
    return 'Lizenz: $license ($url)';
  }

  @override
  String creditSource(String url) {
    return 'Quelle: $url';
  }

  @override
  String creditChanges(String changes) {
    return 'Änderungen: $changes';
  }
}
