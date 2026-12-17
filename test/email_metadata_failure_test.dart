import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pegma/core/utils/useful_methods.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  tearDown(() {
    for (final name in [
      'dev.fluttercommunity.plus/package_info',
      'pegma/device_info',
      'plugins.flutter.io/url_launcher',
      'flutter/platform',
    ]) {
      messenger.setMockMethodCallHandler(MethodChannel(name), null);
    }
  });

  for (final canOpenMail in [true, false]) {
    testWidgets('Metadata failure with mail available: $canOpenMail', (
      tester,
    ) async {
      Uri? launched;
      String? copied;
      messenger.setMockMethodCallHandler(
        const MethodChannel('dev.fluttercommunity.plus/package_info'),
        (_) async => throw PlatformException(code: 'unavailable'),
      );
      messenger.setMockMethodCallHandler(
        const MethodChannel('pegma/device_info'),
        (_) async => {
          'osName': 'iOS',
          'osVersion': '27.2',
          'model': 'iPhone18,4',
        },
      );
      messenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/url_launcher'),
        (call) async {
          launched = Uri.parse((call.arguments as Map)['url'] as String);
          return canOpenMail;
        },
      );
      messenger.setMockMethodCallHandler(SystemChannels.platform, (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String;
        }
        return null;
      });
      late BuildContext context;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (value) {
                context = value;
                return const SizedBox();
              },
            ),
          ),
        ),
      );

      await sendEmail(context, 'test@example.com', 'report bug');
      await tester.pump();

      expect(launched!.path, 'test@example.com');
      expect(launched!.queryParameters['subject'], 'report bug pegma');
      expect(
        launched!.queryParameters['body'],
        '\n\n--------------------------------------\n'
        'Application Name: unknown\n'
        'iOS: 27.2\n'
        'Device Model: iPhone18,4\n'
        'App Version: unknown\n'
        'App Build: unknown',
      );
      expect(copied, canOpenMail ? isNull : 'test@example.com');
      if (!canOpenMail) {
        expect(find.text('email copied to clipboard'), findsOneWidget);
      }
    });
  }
}
