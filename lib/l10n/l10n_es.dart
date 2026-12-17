// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'l10n.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class SEs extends S {
  SEs([String locale = 'es']) : super(locale);

  @override
  String get language => 'idioma';

  @override
  String appDescription(String appName) {
    return 'el nombre $appName es un juego de palabras que combina: \"peg\" (clavija, ficha) que es el elemento principal del juego y \"theorema\", que se asocia con el rigor y la lógica matemática.';
  }

  @override
  String get rateTheApp => 'califica la aplicación';

  @override
  String get shareWithFriends => 'compartir con amigos';

  @override
  String get projectWebsite => 'sitio web del proyecto';

  @override
  String get funFact =>
      'dato curioso: hice la fuente específicamente para esta aplicación, por diversión y para darle unicidad con ';

  @override
  String get githubRepository => 'repositorio de github';

  @override
  String get myWebsite => 'mi sitio web';

  @override
  String get myOtherApps => 'mis otras aplicaciones';

  @override
  String get xTwitter => 'x (twitter)';

  @override
  String get rulesOne =>
      'el tablero tiene agujeros llenos de clavijas, normalmente con el agujero central vacío.';

  @override
  String get rulesTwo =>
      'movimiento: una clavija salta sobre otra adyacente (horizontal o verticalmente) hacia un agujero vacío justo detrás. la clavija saltada se elimina.';

  @override
  String get rulesThree =>
      'objetivo: eliminar tantas clavijas como sea posible, idealmente dejando solo una — en el centro.';

  @override
  String get pegSolitaireOrSolitaireOnPegsOriginatedInEuropeIn =>
      'el solitario de clavijas, o solitario en clavijas, se originó en europa en el siglo xvii y rápidamente se hizo popular en francia.';

  @override
  String get theEarliestDocumentedMentionOfTheGameIsIn1687 =>
      'la mención documentada más antigua del juego es de 1687 en un libro del escritor francés bernard lebonn, que describe un tablero con 33 agujeros.';

  @override
  String get theClassicBoardHasACrossShape77Squares33 =>
      'el tablero clásico tiene forma de cruz: 7×7 casillas, 33 llenas de clavijas y la casilla central vacía. además de la forma clásica, existen tableros circulares, triangulares y otros no estándar con diferentes números de clavijas.';

  @override
  String get theGoalIsToRemoveAllPegsLeavingOnlyOne =>
      'el objetivo es eliminar todas las clavijas dejando solo una en el centro. dato interesante: para el tablero clásico de 33 clavijas, solo existe una ruta de solución perfecta, aunque los jugadores suelen encontrar muchas variaciones intermedias.';

  @override
  String get pegSolitaireIsNotOnlyAGameButAlsoA =>
      'el solitario de clavijas no es solo un juego, sino también un tema de estudio matemático. los combinatorialistas y lógicos lo han usado para explorar estrategias, movimientos óptimos y técnicas de resolución de problemas.';

  @override
  String get inThe19thCenturyTheGameSpreadAcrossEuropeAnd =>
      'en el siglo xix, el juego se extendió por europa e inglaterra, convirtiéndose en un pasatiempo popular en los círculos aristocráticos. las versiones modernas ahora existen como juegos de computadora, aplicaciones móviles y rompecabezas en línea.';

  @override
  String get settings => 'configuración';

  @override
  String get rules => 'reglas';

  @override
  String get story => 'historia';

  @override
  String get about => 'acerca de';

  @override
  String get others => 'otros';

  @override
  String get darkTheme => 'tema oscuro';

  @override
  String get reportBug => 'informar error';

  @override
  String get requestFeature => 'solicitar función';

  @override
  String get shareFeedback => 'enviar comentarios';

  @override
  String get discoverPegmaAFreeOpensourceTakeOnTheClassicPeg =>
      'descubre pegma — una versión gratuita y de código abierto del clásico solitario de clavijas. ¡disfruta del rompecabezas atemporal en tu dispositivo móvil!';

  @override
  String get gameTutorialText =>
      '1. objetivo: deja la menor cantidad de piezas posible.\n2. las piezas saltan sobre las adyacentes hacia un espacio vacío.\n3. las piezas saltadas se eliminan.';

  @override
  String get restart => 'reiniciar';

  @override
  String get menu => 'menú';

  @override
  String get nextLevel => 'siguiente nivel';

  @override
  String get youWon => 'ganaste :)';

  @override
  String get noMoreMoves => 'no hay más movimientos';

  @override
  String get ok => 'ok';

  @override
  String get cancel => 'cancelar';

  @override
  String get startAgain => '¿empezar de nuevo?';

  @override
  String get yes => 'sí';

  @override
  String get again => 'otra vez';

  @override
  String get levelCompleted => 'nivel completado';

  @override
  String get doContinue => 'continuar';

  @override
  String get youHaveAnUnfinishedGame => 'tienes una partida sin terminar';

  @override
  String get howToPlay => 'cómo jugar';

  @override
  String get tutorialStep1 =>
      'este es el tablero. las clavijas (círculos llenos) pueden saltar unas sobre otras hacia agujeros vacíos.';

  @override
  String get tutorialStep2 =>
      'toca una clavija para seleccionarla. la clavija seleccionada se resalta.';

  @override
  String get tutorialStep3 =>
      'los puntos resaltados muestran dónde puedes moverte. toca un punto para saltar allí.';

  @override
  String get tutorialStep4 =>
      'la clavija salta sobre la clavija del medio hacia el agujero vacío.';

  @override
  String get tutorialStep5 =>
      'la clavija saltada se elimina. sigue hasta que quede solo una clavija.';

  @override
  String get previous => 'anterior';

  @override
  String get next => 'siguiente';

  @override
  String get done => 'hecho';

  @override
  String get play => 'jugar';

  @override
  String get allLevelsCompleted =>
      'completaste todos los niveles :)\n se agregarán más niveles más adelante.';
}
