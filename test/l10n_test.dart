import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pegma/l10n/l10n.dart';

void main() {
  final arbFiles = Directory('lib/l10n')
      .listSync()
      .whereType<File>()
      .where((file) => file.path.endsWith('.arb'))
      .toList();

  Map<String, Map<String, dynamic>> loadBundles() {
    return {
      for (final file in arbFiles)
        file.uri.pathSegments.last:
            jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
    };
  }

  test('locales share keys, placeholders, and plural metadata', () {
    final bundles = loadBundles();
    expect(bundles.keys, {
      'intl_de.arb',
      'intl_en.arb',
      'intl_es.arb',
      'intl_fr.arb',
      'intl_it.arb',
      'intl_ru.arb',
    });

    final template = bundles['intl_en.arb']!;
    final messageKeys = template.keys.where((key) => !key.startsWith('@'));
    final placeholderPattern = RegExp(
      r'\{(\w+)(?:\s*,\s*(plural|select|selectordinal))?',
    );

    for (final entry in bundles.entries) {
      final keys = entry.value.keys.where((key) => !key.startsWith('@'));
      expect(keys.toSet(), messageKeys.toSet(), reason: entry.key);

      for (final key in messageKeys) {
        final message = entry.value[key] as String;
        expect(message, isNotEmpty, reason: '${entry.key} $key');
        final tokens = placeholderPattern
            .allMatches(message)
            .map((match) => (name: match.group(1)!, kind: match.group(2)))
            .toList();
        final metadata = template['@$key'];
        final declared = metadata is Map && metadata['placeholders'] is Map
            ? (metadata['placeholders'] as Map).keys.cast<String>().toSet()
            : <String>{};
        expect(
          tokens.map((token) => token.name).toSet(),
          declared,
          reason: '${entry.key} $key',
        );
        final localeMetadata = entry.value['@$key'];
        if (localeMetadata is Map &&
            localeMetadata['placeholders'] is Map &&
            metadata is Map &&
            metadata['placeholders'] is Map) {
          final localePlaceholders = localeMetadata['placeholders'] as Map;
          final templatePlaceholders = metadata['placeholders'] as Map;
          for (final name in declared) {
            expect(
              localePlaceholders[name]?['type'],
              templatePlaceholders[name]['type'],
              reason: '${entry.key} $key $name',
            );
          }
        }

        for (final token in tokens.where((token) => token.kind != null)) {
          final placeholder = (metadata as Map)['placeholders'][token.name];
          expect(
            placeholder['type'],
            anyOf('int', 'num'),
            reason: '${entry.key} $key ${token.name}',
          );
          expect(
            message,
            contains('other'),
            reason: '${entry.key} $key needs an other branch',
          );
        }
      }
    }

    expect(
      (template['@appDescription'] as Map)['placeholders']['appName']['type'],
      'String',
    );
  });

  test('each language bundle keeps its translation and placeholder', () async {
    final bundles = loadBundles();
    expect(S.supportedLocales.map((locale) => locale.languageCode), [
      'en',
      'de',
      'es',
      'fr',
      'it',
      'ru',
    ]);

    for (final locale in S.supportedLocales) {
      final bundle = bundles['intl_${locale.languageCode}.arb']!;
      final strings = await S.delegate.load(locale);

      expect(strings.language, bundle['language']);
      expect(strings.allLevelsCompleted, bundle['allLevelsCompleted']);
      expect(strings.gameTutorialText, bundle['gameTutorialText']);
      expect(
        strings.appDescription('Pegma'),
        (bundle['appDescription'] as String).replaceAll('{appName}', 'Pegma'),
      );
      expect(strings.appDescription('Pegma'), isNot(contains('{appName}')));
    }
  });

  testWidgets('S.of resolves the app locales used in settings', (tester) async {
    const appLocales = [
      Locale('en', 'US'),
      Locale('de', 'DE'),
      Locale('es', 'ES'),
      Locale('fr', 'FR'),
      Locale('it', 'IT'),
      Locale('ru', 'RU'),
    ];

    for (final locale in appLocales) {
      await tester.pumpWidget(
        Localizations(
          locale: locale,
          delegates: S.localizationsDelegates,
          child: Builder(
            builder: (context) {
              expect(S.of(context).localeName, locale.languageCode);
              expect(
                MaterialLocalizations.of(context).cancelButtonLabel,
                isNotEmpty,
              );
              expect(
                CupertinoLocalizations.of(context).cancelButtonLabel,
                isNotEmpty,
              );
              return const SizedBox();
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byType(SizedBox), findsOneWidget);
    }
  });
}
