// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class SIt extends S {
  SIt([String locale = 'it']) : super(locale);

  @override
  String get language => 'lingua';

  @override
  String appDescription(String appName) {
    return 'il nome $appName è un gioco di parole che combina: \"peg\" (piolo, pedina) - l’elemento principale del gioco - e \"theorema\", associato al rigore e alla logica matematica.';
  }

  @override
  String get rateTheApp => 'valuta l\'app';

  @override
  String get shareWithFriends => 'condividi con gli amici';

  @override
  String get projectWebsite => 'sito web del progetto';

  @override
  String get funFact =>
      'curiosità: ho creato io stesso il font appositamente per questa app, per renderla unica e divertente con ';

  @override
  String get githubRepository => 'repository github';

  @override
  String get myWebsite => 'il mio sito web';

  @override
  String get myOtherApps => 'le mie altre app';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get rulesOne =>
      'il tabellone ha dei fori riempiti con pioli, di solito con il foro centrale vuoto.';

  @override
  String get rulesTwo =>
      'mossa: un piolo salta sopra un piolo adiacente (in orizzontale o in verticale) in un foro vuoto immediatamente oltre. il piolo saltato viene rimosso.';

  @override
  String get rulesThree =>
      'obiettivo: rimuovere il maggior numero possibile di pioli, idealmente lasciandone solo uno - al centro.';

  @override
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn =>
      'il solitario con i pioli, o peg solitaire, ha avuto origine in europa nel xvii secolo e divenne rapidamente popolare in francia.';

  @override
  String get theEarliestDocumentedMentionOfTheGameIsIn1687 =>
      'la prima menzione documentata del gioco risale al 1687 in un libro dello scrittore francese bernard lebonn, che descrive una tavola con 33 fori.';

  @override
  String get theClassicBoardHasACrossShape77Squares33 =>
      'il tabellone classico ha la forma di una croce: 7×7 caselle, 33 riempite con pioli e quella centrale vuota. oltre alla forma classica, esistono tavole circolari, triangolari e altre forme non standard con diversi numeri di pioli.';

  @override
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne =>
      'l\'obiettivo è rimuovere tutti i pioli, lasciandone solo uno al centro. fatto interessante: per il tabellone classico con 33 pioli esiste un solo percorso di soluzione perfetta, anche se i giocatori spesso trovano molte varianti intermedie.';

  @override
  String get pegSolitaireIsNotOnlyAGameButAlsoA =>
      'il peg solitaire non è solo un gioco, ma anche un oggetto di studio matematico. i combinatoristi e i logici lo hanno utilizzato per esplorare strategie, mosse ottimali e tecniche di problem solving.';

  @override
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd =>
      'nel xix secolo il gioco si diffuse in tutta europa e in inghilterra, diventando un passatempo popolare tra gli aristocratici. oggi esistono versioni moderne come giochi per computer, app mobili e puzzle online.';

  @override
  String get settings => 'impostazioni';

  @override
  String get rules => 'regole';

  @override
  String get story => 'storia';

  @override
  String get about => 'informazioni';

  @override
  String get others => 'altro';

  @override
  String get darkTheme => 'tema scuro';

  @override
  String get reportBug => 'segnala un bug';

  @override
  String get requestFeature => 'richiedi una funzione';

  @override
  String get shareFeedback => 'invia un feedback';

  @override
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg =>
      'scopri pegma - una versione gratuita e open-source del classico peg solitaire! goditi il puzzle senza tempo sul tuo dispositivo mobile!';

  @override
  String get gameTutorialText =>
      '1. obiettivo: lasciare il minor numero possibile di pedine.\n2. le pedine saltano sopra quelle adiacenti in uno spazio vuoto.\n3. le pedine saltate vengono rimosse.';

  @override
  String get restart => 'ricomincia';

  @override
  String get menu => 'menu';

  @override
  String get nextLevel => 'livello successivo';

  @override
  String get youWon => 'hai vinto :)';

  @override
  String get noMoreMoves => 'nessuna mossa disponibile';

  @override
  String get ok => 'ok';

  @override
  String get cancel => 'annulla';

  @override
  String get startAgain => 'ricominciare?';

  @override
  String get yes => 'sì';

  @override
  String get again => 'ancora';

  @override
  String get levelCompleted => 'livello completato';

  @override
  String get doContinue => 'continua';

  @override
  String get youHaveAnUnfinishedGame => 'hai una partita non terminata';

  @override
  String get howToPlay => 'come giocare';

  @override
  String get tutorialStep1 =>
      'questa è la tavola. i pioli (cerchi pieni) possono saltare uno sopra l’altro in fori vuoti.';

  @override
  String get tutorialStep2 =>
      'tocca un piolo per selezionarlo. il piolo selezionato viene evidenziato.';

  @override
  String get tutorialStep3 =>
      'i punti evidenziati mostrano dove puoi muoverti. tocca un punto per saltarci sopra.';

  @override
  String get tutorialStep4 =>
      'il piolo salta sopra quello centrale nel foro vuoto.';

  @override
  String get tutorialStep5 =>
      'il piolo saltato viene rimosso. continua finché non rimane un solo piolo.';

  @override
  String get previous => 'precedente';

  @override
  String get next => 'successivo';

  @override
  String get done => 'fatto';

  @override
  String get play => 'gioca';

  @override
  String get allLevelsCompleted =>
      'hai completato tutti i livelli :)\n altri livelli verranno aggiunti in seguito.';
}
