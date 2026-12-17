// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class SDe extends S {
  SDe([String locale = 'de']) : super(locale);

  @override
  String get language => 'sprache';

  @override
  String appDescription(String appName) {
    return 'der name $appName ist ein wortspiel, das kombiniert: „peg“ (stift, spielstein) ist das hauptelement des spiels und „theorema“, das mit mathematischer strenge und logik verbunden ist.';
  }

  @override
  String get rateTheApp => 'app bewerten';

  @override
  String get shareWithFriends => 'mit freunden teilen';

  @override
  String get projectWebsite => 'projekt-website';

  @override
  String get funFact =>
      'fun fact: ich habe die schrift speziell für diese app selbst erstellt – für einzigartigkeit und spaß mit ';

  @override
  String get githubRepository => 'github-repository';

  @override
  String get myWebsite => 'meine website';

  @override
  String get myOtherApps => 'meine anderen apps';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get rulesOne =>
      'das brett hat löcher, die mit stiften gefüllt sind, normalerweise ist das mittlere loch leer.';

  @override
  String get rulesTwo =>
      'zug: ein stift springt über einen angrenzenden stift (horizontal oder vertikal) in ein dahinter liegendes leeres loch. der übersprungene stift wird entfernt.';

  @override
  String get rulesThree =>
      'ziel: entferne so viele stifte wie möglich, idealerweise bleibt nur einer — in der mitte.';

  @override
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn =>
      'peg solitaire, oder solitaire mit stiften, entstand im 17. jahrhundert in europa und wurde in frankreich schnell populär.';

  @override
  String get theEarliestDocumentedMentionOfTheGameIsIn1687 =>
      'die früheste dokumentierte erwähnung des spiels stammt aus dem jahr 1687 in einem buch des französischen schriftstellers bernard lebonn, das ein brett mit 33 löchern beschreibt.';

  @override
  String get theClassicBoardHasACrossShape77Squares33 =>
      'das klassische brett hat eine kreuzform: 7×7 felder, 33 davon mit stiften gefüllt, das mittlere feld ist leer. neben der klassischen form gibt es runde, dreieckige und andere ungewöhnliche bretter mit unterschiedlicher anzahl von stiften.';

  @override
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne =>
      'das ziel ist, alle stifte zu entfernen, sodass nur einer in der mitte übrig bleibt. interessante tatsache: für das klassische brett mit 33 stiften gibt es nur einen perfekten lösungsweg, obwohl spieler oft viele zwischenvarianten entdecken.';

  @override
  String get pegSolitaireIsNotOnlyAGameButAlsoA =>
      'peg solitaire ist nicht nur ein spiel, sondern auch ein gegenstand mathematischer untersuchungen. kombinatoriker und logiker haben es genutzt, um strategien, optimale züge und problemlösetechniken zu erforschen.';

  @override
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd =>
      'im 19. jahrhundert verbreitete sich das spiel in europa und england und wurde zu einer beliebten freizeitbeschäftigung in aristokratischen kreisen. moderne versionen existieren heute als computerspiele, mobile apps und online-puzzles.';

  @override
  String get settings => 'einstellungen';

  @override
  String get rules => 'regeln';

  @override
  String get story => 'geschichte';

  @override
  String get about => 'über';

  @override
  String get others => 'sonstiges';

  @override
  String get darkTheme => 'dunkles thema';

  @override
  String get reportBug => 'bug melden';

  @override
  String get requestFeature => 'funktion anfragen';

  @override
  String get shareFeedback => 'feedback teilen';

  @override
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg =>
      'entdecke pegma — eine kostenlose, quelloffene version des klassischen peg solitaire! genieße das zeitlose puzzle auf deinem mobilen gerät!';

  @override
  String get gameTutorialText =>
      '1. ziel: lasse so wenige steine wie möglich übrig.\n2. steine springen über angrenzende in einen leeren platz.\n3. übersprungene steine werden entfernt.';

  @override
  String get restart => 'neu starten';

  @override
  String get menu => 'menü';

  @override
  String get nextLevel => 'nächstes level';

  @override
  String get youWon => 'du hast gewonnen :)';

  @override
  String get noMoreMoves => 'keine züge mehr';

  @override
  String get ok => 'ok';

  @override
  String get cancel => 'abbrechen';

  @override
  String get startAgain => 'nochmal starten?';

  @override
  String get yes => 'ja';

  @override
  String get again => 'nochmal';

  @override
  String get levelCompleted => 'level abgeschlossen';

  @override
  String get doContinue => 'fortfahren';

  @override
  String get youHaveAnUnfinishedGame => 'du hast ein unbeendetes spiel';

  @override
  String get howToPlay => 'so spielst du';

  @override
  String get tutorialStep1 =>
      'das ist das brett. stifte (gefüllte kreise) können über andere in leere löcher springen.';

  @override
  String get tutorialStep2 =>
      'tippe auf einen stift, um ihn auszuwählen. der ausgewählte stift wird hervorgehoben.';

  @override
  String get tutorialStep3 =>
      'markierte punkte zeigen, wohin du ziehen kannst. tippe auf einen punkt, um dort hinzuspringen.';

  @override
  String get tutorialStep4 =>
      'der stift springt über den mittleren stift in das leere loch.';

  @override
  String get tutorialStep5 =>
      'der übersprungene stift wird entfernt. mache weiter, bis nur noch ein stift übrig ist.';

  @override
  String get previous => 'zurück';

  @override
  String get next => 'weiter';

  @override
  String get done => 'fertig';

  @override
  String get play => 'spielen';

  @override
  String get allLevelsCompleted =>
      'du hast alle level abgeschlossen :)\n weitere level werden später hinzugefügt.';
}
