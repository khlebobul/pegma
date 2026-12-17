import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:pegma/core/utils/useful_methods.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() {
    PackageInfo.setMockInitialValues(
      appName: 'Pegma',
      packageName: 'com.khlebobul.pegma',
      version: '1.11.8',
      buildNumber: '44',
      buildSignature: '',
    );
  });

  tearDown(() {
    for (final name in [
      'pegma/device_info',
      'plugins.flutter.io/url_launcher',
      'flutter/platform',
    ]) {
      messenger.setMockMethodCallHandler(MethodChannel(name), null);
    }
  });

  for (final scenario in [
    'diagnostics',
    'missing diagnostics',
    'no mail app',
    'launch error',
  ]) {
    testWidgets('Feedback email: $scenario', (tester) async {
      Uri? launched;
      String? copied;
      messenger.setMockMethodCallHandler(
        const MethodChannel('pegma/device_info'),
        (_) async {
          if (scenario == 'missing diagnostics') {
            throw PlatformException(code: 'unavailable');
          }
          return {'osName': 'iOS', 'osVersion': '27.2', 'model': 'iPhone18,4'};
        },
      );
      messenger.setMockMethodCallHandler(
        const MethodChannel('plugins.flutter.io/url_launcher'),
        (call) async {
          launched = Uri.parse((call.arguments as Map)['url'] as String);
          if (scenario == 'launch error') {
            throw PlatformException(code: 'unavailable');
          }
          return scenario != 'no mail app';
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

      expect(launched!.scheme, 'mailto');
      expect(launched!.path, 'test@example.com');
      expect(launched!.queryParameters['subject'], 'report bug pegma');
      final body = launched!.queryParameters['body']!;
      expect(
        body,
        startsWith(
          '\n\n--------------------------------------\nApplication Name: Pegma\n',
        ),
      );
      expect(body, endsWith('App Version: 1.11.8\nApp Build: 44'));
      expect(
        body,
        contains(
          scenario == 'missing diagnostics'
              ? 'Device Model: unknown'
              : 'iOS: 27.2\nDevice Model: iPhone18,4',
        ),
      );
      if (scenario == 'no mail app' || scenario == 'launch error') {
        expect(copied, 'test@example.com');
        expect(find.text('email copied to clipboard'), findsOneWidget);
      } else {
        expect(copied, isNull);
      }
    });
  }
}
