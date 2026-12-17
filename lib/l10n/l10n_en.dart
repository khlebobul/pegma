// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SEn extends S {
  SEn([String locale = 'en']) : super(locale);

  @override
  String get language => 'language';

  @override
  String appDescription(String appName) {
    return 'the name $appName is a play on words that combines: \"peg\" (peg, token) is the main element of the game and \"theorema\", which is associated with mathematical rigor and logic.';
  }

  @override
  String get rateTheApp => 'rate the app';

  @override
  String get shareWithFriends => 'share with friends';

  @override
  String get projectWebsite => 'project website';

  @override
  String get funFact =>
      'fun fact: i made the font specifically for this app myself for uniqueness and fun with ';

  @override
  String get githubRepository => 'github repository';

  @override
  String get myWebsite => 'my website';

  @override
  String get myOtherApps => 'my other apps';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get rulesOne =>
      'the board has holes filled with pegs, usually with the center hole empty.';

  @override
  String get rulesTwo =>
      'move: a peg jumps over an adjacent peg (horizontally or vertically) into an empty hole right beyond it. the jumped peg is removed.';

  @override
  String get rulesThree =>
      'goal: remove as many pegs as possible, ideally leaving only one — in the center.';

  @override
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn =>
      'peg solitaire, or solitaire on pegs, originated in europe in the 17th century and quickly became popular in france.';

  @override
  String get theEarliestDocumentedMentionOfTheGameIsIn1687 =>
      'the earliest documented mention of the game is in 1687 in a book by french writer bernard lebonn, describing a board with 33 holes.';

  @override
  String get theClassicBoardHasACrossShape77Squares33 =>
      'the classic board has a cross shape: 7×7 squares, 33 filled with pegs, the center square empty. besides the classic shape, there are circular, triangular, and other non-standard boards with different numbers of pegs.';

  @override
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne =>
      'the goal is to remove all pegs, leaving only one in the center. interesting fact: for the classic 33-peg board, there is only one perfect solution path, although players often find many intermediate variations.';

  @override
  String get pegSolitaireIsNotOnlyAGameButAlsoA =>
      'peg solitaire is not only a game but also a subject of mathematical study. combinatorialists and logicians have used it to explore strategies, optimal moves, and problem-solving techniques.';

  @override
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd =>
      'in the 19th century, the game spread across europe and england, becoming a popular pastime in aristocratic circles. modern versions now exist as computer games, mobile apps, and online puzzles.';

  @override
  String get settings => 'settings';

  @override
  String get rules => 'rules';

  @override
  String get story => 'story';

  @override
  String get about => 'about';

  @override
  String get others => 'others';

  @override
  String get darkTheme => 'dark theme';

  @override
  String get reportBug => 'report bug';

  @override
  String get requestFeature => 'request feature';

  @override
  String get shareFeedback => 'share feedback';

  @override
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg =>
      'Discover Pegma — a free, open-source take on the classic Peg Solitaire! Enjoy the timeless puzzle on your mobile device!';

  @override
  String get gameTutorialText =>
      '1. goal: leave as few pieces as possible.\n2. pieces jump over adjacent ones into an empty space.\n3. jumped pieces are removed.';

  @override
  String get restart => 'restart';

  @override
  String get menu => 'menu';

  @override
  String get nextLevel => 'next level';

  @override
  String get youWon => 'you won :)';

  @override
  String get noMoreMoves => 'no more moves';

  @override
  String get ok => 'ok';

  @override
  String get cancel => 'cancel';

  @override
  String get startAgain => 'start again?';

  @override
  String get yes => 'yes';

  @override
  String get again => 'again';

  @override
  String get levelCompleted => 'level completed';

  @override
  String get doContinue => 'continue';

  @override
  String get youHaveAnUnfinishedGame => 'you have an unfinished game';

  @override
  String get howToPlay => 'how to play';

  @override
  String get tutorialStep1 =>
      'this is the board. pegs (filled circles) can jump over each other into empty holes.';

  @override
  String get tutorialStep2 =>
      'tap a peg to select it. the selected peg is highlighted.';

  @override
  String get tutorialStep3 =>
      'highlighted dots show where you can move. tap a dot to jump there.';

  @override
  String get tutorialStep4 =>
      'the peg jumps over the middle peg into the empty hole.';

  @override
  String get tutorialStep5 =>
      'the jumped peg is removed. keep going until only one peg remains.';

  @override
  String get previous => 'previous';

  @override
  String get next => 'next';

  @override
  String get done => 'done';

  @override
  String get play => 'play';

  @override
  String get allLevelsCompleted =>
      'you completed all levels:)\n more levels will be added later.';
}
