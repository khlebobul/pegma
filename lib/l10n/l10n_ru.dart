// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class SRu extends S {
  SRu([String locale = 'ru']) : super(locale);

  @override
  String get language => 'язык';

  @override
  String appDescription(String appName) {
    return 'название $appName - это игра слов, которая объединяет: \"peg\" (колышек, фишка) - основной элемент игры и \"theorema\", что связано с математической строгостью и логикой.';
  }

  @override
  String get rateTheApp => 'оценить приложение';

  @override
  String get shareWithFriends => 'поделиться с друзьями';

  @override
  String get projectWebsite => 'сайт проекта';

  @override
  String get funFact =>
      'интересный факт: я сделал шрифт специально для этого приложения сам — для уникальности и ради веселья ';

  @override
  String get githubRepository => 'репозиторий github';

  @override
  String get myWebsite => 'мой сайт';

  @override
  String get myOtherApps => 'мои другие приложения';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get rulesOne =>
      'доска имеет отверстия, заполненные фишками, обычно центральное отверстие пустое.';

  @override
  String get rulesTwo =>
      'ход: фишка перепрыгивает через соседнюю фишку (по горизонтали или вертикали) в пустое отверстие сразу за ней. перепрыгнутая фишка убирается.';

  @override
  String get rulesThree =>
      'цель: убрать как можно больше фишек, в идеале оставить только одну — в центре.';

  @override
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn =>
      'игра «peg solitaire» или «солитер на фишках» возникла в европе в 17 веке и быстро стала популярной во франции.';

  @override
  String get theEarliestDocumentedMentionOfTheGameIsIn1687 =>
      'самое раннее упоминание об игре датируется 1687 годом — в книге французского писателя бернара лебонна, где описана доска с 33 отверстиями.';

  @override
  String get theClassicBoardHasACrossShape77Squares33 =>
      'классическая доска имеет форму креста: 7×7 клеток, 33 из них заняты фишками, центральная клетка пустая. кроме классической формы, существуют круглые, треугольные и другие нестандартные доски с разным количеством фишек.';

  @override
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne =>
      'цель — убрать все фишки, оставив только одну в центре. интересный факт: для классической доски с 33 фишками существует только один идеальный путь решения, хотя игроки часто находят множество промежуточных вариаций.';

  @override
  String get pegSolitaireIsNotOnlyAGameButAlsoA =>
      '«peg solitaire» — это не только игра, но и объект математического изучения. комбинаторики и логики использовали ее для исследования стратегий, оптимальных ходов и методов решения задач.';

  @override
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd =>
      'в 19 веке игра распространилась по европе и англии, став популярным развлечением в аристократических кругах. современные версии существуют в виде компьютерных игр, мобильных приложений и онлайн-головоломок.';

  @override
  String get settings => 'настройки';

  @override
  String get rules => 'правила';

  @override
  String get story => 'история';

  @override
  String get about => 'о приложении';

  @override
  String get others => 'другое';

  @override
  String get darkTheme => 'темная тема';

  @override
  String get reportBug => 'сообщить об ошибке';

  @override
  String get requestFeature => 'запросить функцию';

  @override
  String get shareFeedback => 'оставить отзыв';

  @override
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg =>
      ' Откройте для себя Pegma — бесплатную версию классического пасьянса Peg Solitaire с открытым исходным кодом! Наслаждайтесь этим классическим пасьянсом на мобильном устройстве!';

  @override
  String get gameTutorialText =>
      '1. цель: оставить как можно меньше фишек.\n2. фишки перепрыгивают через соседние в пустое место.\n3. перепрыгнутые фишки убираются.';

  @override
  String get restart => 'заново';

  @override
  String get menu => 'меню';

  @override
  String get nextLevel => 'далее';

  @override
  String get youWon => 'победа :)';

  @override
  String get noMoreMoves => 'нет ходов';

  @override
  String get ok => 'ок';

  @override
  String get cancel => 'отмена';

  @override
  String get startAgain => 'начать заново?';

  @override
  String get yes => 'да';

  @override
  String get again => 'заново';

  @override
  String get levelCompleted => 'уровень пройден';

  @override
  String get doContinue => 'продолжить';

  @override
  String get youHaveAnUnfinishedGame => 'у вас есть незавершенная игра';

  @override
  String get howToPlay => 'как играть';

  @override
  String get tutorialStep1 =>
      'это игровая доска. фишки (заполненные круги) могут прыгать друг через друга в пустые лунки.';

  @override
  String get tutorialStep2 =>
      'нажмите на фишку, чтобы выбрать ее. выбранная фишка подсвечивается.';

  @override
  String get tutorialStep3 =>
      'подсвеченные точки показывают, куда можно сходить. нажмите на точку, чтобы прыгнуть туда.';

  @override
  String get tutorialStep4 =>
      'фишка перепрыгивает через среднюю фишку в пустую лунку.';

  @override
  String get tutorialStep5 =>
      'перепрыгнутая фишка убирается. продолжайте, пока не останется только одна фишка.';

  @override
  String get previous => 'назад';

  @override
  String get next => 'далее';

  @override
  String get done => 'готово';

  @override
  String get play => 'играть';

  @override
  String get allLevelsCompleted =>
      'вы прошли все уровни :)\nновые уровни будут добавлены позже.';
}
