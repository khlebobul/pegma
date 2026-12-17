import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'l10n_de.dart';
import 'l10n_en.dart';
import 'l10n_es.dart';
import 'l10n_fr.dart';
import 'l10n_it.dart';
import 'l10n_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of S
/// returned by `S.of(context)`.
///
/// Applications need to include `S.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: S.localizationsDelegates,
///   supportedLocales: S.supportedLocales,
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
/// be consistent with the languages listed in the S.supportedLocales
/// property.
abstract class S {
  S(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static S of(BuildContext context) {
    return Localizations.of<S>(context, S)!;
  }

  static const LocalizationsDelegate<S> delegate = _SDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('de'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ru'),
  ];

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'language'**
  String get language;

  /// Description of the app name meaning
  ///
  /// In en, this message translates to:
  /// **'the name {appName} is a play on words that combines: \"peg\" (peg, token) is the main element of the game and \"theorema\", which is associated with mathematical rigor and logic.'**
  String appDescription(String appName);

  /// No description provided for @rateTheApp.
  ///
  /// In en, this message translates to:
  /// **'rate the app'**
  String get rateTheApp;

  /// No description provided for @shareWithFriends.
  ///
  /// In en, this message translates to:
  /// **'share with friends'**
  String get shareWithFriends;

  /// No description provided for @projectWebsite.
  ///
  /// In en, this message translates to:
  /// **'project website'**
  String get projectWebsite;

  /// No description provided for @funFact.
  ///
  /// In en, this message translates to:
  /// **'fun fact: i made the font specifically for this app myself for uniqueness and fun with '**
  String get funFact;

  /// No description provided for @githubRepository.
  ///
  /// In en, this message translates to:
  /// **'github repository'**
  String get githubRepository;

  /// No description provided for @myWebsite.
  ///
  /// In en, this message translates to:
  /// **'my website'**
  String get myWebsite;

  /// No description provided for @myOtherApps.
  ///
  /// In en, this message translates to:
  /// **'my other apps'**
  String get myOtherApps;

  /// No description provided for @xTwitter.
  ///
  /// In en, this message translates to:
  /// **'x (twitter)'**
  String get xTwitter;

  /// No description provided for @rulesOne.
  ///
  /// In en, this message translates to:
  /// **'the board has holes filled with pegs, usually with the center hole empty.'**
  String get rulesOne;

  /// No description provided for @rulesTwo.
  ///
  /// In en, this message translates to:
  /// **'move: a peg jumps over an adjacent peg (horizontally or vertically) into an empty hole right beyond it. the jumped peg is removed.'**
  String get rulesTwo;

  /// No description provided for @rulesThree.
  ///
  /// In en, this message translates to:
  /// **'goal: remove as many pegs as possible, ideally leaving only one — in the center.'**
  String get rulesThree;

  /// No description provided for @pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn.
  ///
  /// In en, this message translates to:
  /// **'peg solitaire, or solitaire on pegs, originated in europe in the 17th century and quickly became popular in france.'**
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn;

  /// No description provided for @theEarliestDocumentedMentionOfTheGameIsIn1687.
  ///
  /// In en, this message translates to:
  /// **'the earliest documented mention of the game is in 1687 in a book by french writer bernard lebonn, describing a board with 33 holes.'**
  String get theEarliestDocumentedMentionOfTheGameIsIn1687;

  /// No description provided for @theClassicBoardHasACrossShape77Squares33.
  ///
  /// In en, this message translates to:
  /// **'the classic board has a cross shape: 7×7 squares, 33 filled with pegs, the center square empty. besides the classic shape, there are circular, triangular, and other non-standard boards with different numbers of pegs.'**
  String get theClassicBoardHasACrossShape77Squares33;

  /// No description provided for @theGoalIsToRemoveAllPegsLeavingOnlyOne.
  ///
  /// In en, this message translates to:
  /// **'the goal is to remove all pegs, leaving only one in the center. interesting fact: for the classic 33-peg board, there is only one perfect solution path, although players often find many intermediate variations.'**
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne;

  /// No description provided for @pegSolitaireIsNotOnlyAGameButAlsoA.
  ///
  /// In en, this message translates to:
  /// **'peg solitaire is not only a game but also a subject of mathematical study. combinatorialists and logicians have used it to explore strategies, optimal moves, and problem-solving techniques.'**
  String get pegSolitaireIsNotOnlyAGameButAlsoA;

  /// No description provided for @inThe19thCenturyTheGameSpreadAcrossEuropeAnd.
  ///
  /// In en, this message translates to:
  /// **'in the 19th century, the game spread across europe and england, becoming a popular pastime in aristocratic circles. modern versions now exist as computer games, mobile apps, and online puzzles.'**
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'settings'**
  String get settings;

  /// No description provided for @rules.
  ///
  /// In en, this message translates to:
  /// **'rules'**
  String get rules;

  /// No description provided for @story.
  ///
  /// In en, this message translates to:
  /// **'story'**
  String get story;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'about'**
  String get about;

  /// No description provided for @others.
  ///
  /// In en, this message translates to:
  /// **'others'**
  String get others;

  /// No description provided for @darkTheme.
  ///
  /// In en, this message translates to:
  /// **'dark theme'**
  String get darkTheme;

  /// No description provided for @reportBug.
  ///
  /// In en, this message translates to:
  /// **'report bug'**
  String get reportBug;

  /// No description provided for @requestFeature.
  ///
  /// In en, this message translates to:
  /// **'request feature'**
  String get requestFeature;

  /// No description provided for @shareFeedback.
  ///
  /// In en, this message translates to:
  /// **'share feedback'**
  String get shareFeedback;

  /// No description provided for @discoverPegmaAFreeOpensourceTakeOnTheClassicPeg.
  ///
  /// In en, this message translates to:
  /// **'Discover Pegma — a free, open-source take on the classic Peg Solitaire! Enjoy the timeless puzzle on your mobile device!'**
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg;

  /// No description provided for @gameTutorialText.
  ///
  /// In en, this message translates to:
  /// **'1. goal: leave as few pieces as possible.\n2. pieces jump over adjacent ones into an empty space.\n3. jumped pieces are removed.'**
  String get gameTutorialText;

  /// No description provided for @restart.
  ///
  /// In en, this message translates to:
  /// **'restart'**
  String get restart;

  /// No description provided for @menu.
  ///
  /// In en, this message translates to:
  /// **'menu'**
  String get menu;

  /// No description provided for @nextLevel.
  ///
  /// In en, this message translates to:
  /// **'next level'**
  String get nextLevel;

  /// No description provided for @youWon.
  ///
  /// In en, this message translates to:
  /// **'you won :)'**
  String get youWon;

  /// No description provided for @noMoreMoves.
  ///
  /// In en, this message translates to:
  /// **'no more moves'**
  String get noMoreMoves;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'ok'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'cancel'**
  String get cancel;

  /// No description provided for @startAgain.
  ///
  /// In en, this message translates to:
  /// **'start again?'**
  String get startAgain;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'yes'**
  String get yes;

  /// No description provided for @again.
  ///
  /// In en, this message translates to:
  /// **'again'**
  String get again;

  /// No description provided for @levelCompleted.
  ///
  /// In en, this message translates to:
  /// **'level completed'**
  String get levelCompleted;

  /// No description provided for @doContinue.
  ///
  /// In en, this message translates to:
  /// **'continue'**
  String get doContinue;

  /// No description provided for @youHaveAnUnfinishedGame.
  ///
  /// In en, this message translates to:
  /// **'you have an unfinished game'**
  String get youHaveAnUnfinishedGame;

  /// No description provided for @howToPlay.
  ///
  /// In en, this message translates to:
  /// **'how to play'**
  String get howToPlay;

  /// No description provided for @tutorialStep1.
  ///
  /// In en, this message translates to:
  /// **'this is the board. pegs (filled circles) can jump over each other into empty holes.'**
  String get tutorialStep1;

  /// No description provided for @tutorialStep2.
  ///
  /// In en, this message translates to:
  /// **'tap a peg to select it. the selected peg is highlighted.'**
  String get tutorialStep2;

  /// No description provided for @tutorialStep3.
  ///
  /// In en, this message translates to:
  /// **'highlighted dots show where you can move. tap a dot to jump there.'**
  String get tutorialStep3;

  /// No description provided for @tutorialStep4.
  ///
  /// In en, this message translates to:
  /// **'the peg jumps over the middle peg into the empty hole.'**
  String get tutorialStep4;

  /// No description provided for @tutorialStep5.
  ///
  /// In en, this message translates to:
  /// **'the jumped peg is removed. keep going until only one peg remains.'**
  String get tutorialStep5;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'next'**
  String get next;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'done'**
  String get done;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'play'**
  String get play;

  /// No description provided for @allLevelsCompleted.
  ///
  /// In en, this message translates to:
  /// **'you completed all levels:)\n more levels will be added later.'**
  String get allLevelsCompleted;
}

class _SDelegate extends LocalizationsDelegate<S> {
  const _SDelegate();

  @override
  Future<S> load(Locale locale) {
    return SynchronousFuture<S>(lookupS(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'it',
    'ru',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_SDelegate old) => false;
}

S lookupS(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return SDe();
    case 'en':
      return SEn();
    case 'es':
      return SEs();
    case 'fr':
      return SFr();
    case 'it':
      return SIt();
    case 'ru':
      return SRu();
  }

  throw FlutterError(
    'S.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
