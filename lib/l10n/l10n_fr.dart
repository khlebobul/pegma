// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class SFr extends S {
  SFr([String locale = 'fr']) : super(locale);

  @override
  String get language => 'langue';

  @override
  String appDescription(String appName) {
    return 'le nom $appName est un jeu de mots qui combine : \"peg\" (cheville, jeton) est l\'élément principal du jeu et \"theorema\", qui est associé à la rigueur mathématique et à la logique.';
  }

  @override
  String get rateTheApp => 'noter l\'application';

  @override
  String get shareWithFriends => 'partager avec des amis';

  @override
  String get projectWebsite => 'site web du projet';

  @override
  String get funFact =>
      'fait amusant : j\'ai créé la police spécialement pour cette application moi-même pour l\'unicité et le plaisir avec ';

  @override
  String get githubRepository => 'dépôt github';

  @override
  String get myWebsite => 'mon site web';

  @override
  String get myOtherApps => 'mes autres applications';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get rulesOne =>
      'le plateau a des trous remplis de chevilles, généralement avec le trou central vide.';

  @override
  String get rulesTwo =>
      'mouvement : une cheville saute par-dessus une cheville adjacente (horizontalement ou verticalement) dans un trou vide juste au-delà. la cheville sautée est retirée.';

  @override
  String get rulesThree =>
      'objectif : retirer autant de chevilles que possible, idéalement n\'en laisser qu\'une — au centre.';

  @override
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn =>
      'le solitaire sur chevilles est né en europe au 17e siècle et est rapidement devenu populaire en france.';

  @override
  String get theEarliestDocumentedMentionOfTheGameIsIn1687 =>
      'la première mention documentée du jeu date de 1687 dans un livre de l\'écrivain français bernard lebonn, décrivant un plateau avec 33 trous.';

  @override
  String get theClassicBoardHasACrossShape77Squares33 =>
      'le plateau classique a une forme de croix : 7×7 cases, 33 remplies de chevilles, la case centrale vide. outre la forme classique, il existe des plateaux circulaires, triangulaires et d\'autres plateaux non standard avec différents nombres de chevilles.';

  @override
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne =>
      'l\'objectif est de retirer toutes les chevilles, n\'en laissant qu\'une au centre. fait intéressant : pour le plateau classique à 33 chevilles, il n\'existe qu\'un seul chemin de solution parfait, bien que les joueurs trouvent souvent de nombreuses variations intermédiaires.';

  @override
  String get pegSolitaireIsNotOnlyAGameButAlsoA =>
      'le solitaire sur chevilles n\'est pas seulement un jeu mais aussi un sujet d\'étude mathématique. les combinatoristes et les logiciens l\'ont utilisé pour explorer des stratégies, des mouvements optimaux et des techniques de résolution de problèmes.';

  @override
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd =>
      'au 19e siècle, le jeu s\'est répandu à travers l\'europe et l\'angleterre, devenant un passe-temps populaire dans les cercles aristocratiques. des versions modernes existent maintenant sous forme de jeux informatiques, d\'applications mobiles et de puzzles en ligne.';

  @override
  String get settings => 'paramètres';

  @override
  String get rules => 'règles';

  @override
  String get story => 'histoire';

  @override
  String get about => 'à propos';

  @override
  String get others => 'autres';

  @override
  String get darkTheme => 'thème sombre';

  @override
  String get reportBug => 'signaler un bug';

  @override
  String get requestFeature => 'demander une fonctionnalité';

  @override
  String get shareFeedback => 'partager un commentaire';

  @override
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg =>
      'découvrez pegma — une version gratuite et open source du solitaire sur chevilles classique ! profitez du puzzle intemporel sur votre appareil mobile !';

  @override
  String get gameTutorialText =>
      '1. objectif : laisser le moins de pièces possible.\n2. les pièces sautent par-dessus les pièces adjacentes dans un espace vide.\n3. les pièces sautées sont retirées.';

  @override
  String get restart => 'recommencer';

  @override
  String get menu => 'menu';

  @override
  String get nextLevel => 'niveau suivant';

  @override
  String get youWon => 'vous avez gagné :)';

  @override
  String get noMoreMoves => 'plus de mouvements';

  @override
  String get ok => 'ok';

  @override
  String get cancel => 'annuler';

  @override
  String get startAgain => 'recommencer ?';

  @override
  String get yes => 'oui';

  @override
  String get again => 'encore';

  @override
  String get levelCompleted => 'niveau terminé';

  @override
  String get doContinue => 'continuer';

  @override
  String get youHaveAnUnfinishedGame => 'vous avez un jeu inachevé';

  @override
  String get howToPlay => 'comment jouer';

  @override
  String get tutorialStep1 =>
      'ceci est le plateau. les chevilles (cercles pleins) peuvent sauter les unes par-dessus les autres dans des trous vides.';

  @override
  String get tutorialStep2 =>
      'appuyez sur une cheville pour la sélectionner. la cheville sélectionnée est mise en surbrillance.';

  @override
  String get tutorialStep3 =>
      'les points en surbrillance montrent où vous pouvez vous déplacer. appuyez sur un point pour y sauter.';

  @override
  String get tutorialStep4 =>
      'la cheville saute par-dessus la cheville du milieu dans le trou vide.';

  @override
  String get tutorialStep5 =>
      'la cheville sautée est retirée. continuez jusqu\'à ce qu\'il ne reste plus qu\'une cheville.';

  @override
  String get previous => 'précédent';

  @override
  String get next => 'suivant';

  @override
  String get done => 'terminé';

  @override
  String get play => 'jouer';

  @override
  String get allLevelsCompleted =>
      'vous avez terminé tous les niveaux :)\n plus de niveaux seront ajoutés plus tard.';
}
