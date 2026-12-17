import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> sendEmail(
  BuildContext context,
  String email,
  String subject,
) async {
  PackageInfo? info;
  try {
    info = await PackageInfo.fromPlatform();
  } on Exception {
    // App metadata must not prevent opening a feedback email.
  }
  var device = <String, String>{};
  try {
    device =
        await const MethodChannel('pegma/device_info')
            .invokeMapMethod<String, String>('getInfo') ??
        {};
  } on Exception {
    // Device diagnostics must not prevent opening a feedback email.
  }
  final osName = device['osName'] ?? Platform.operatingSystem;
  final body =
      '\n\n--------------------------------------\n'
      'Application Name: ${info?.appName ?? 'unknown'}\n'
      '$osName: ${device['osVersion'] ?? 'unknown'}\n'
      'Device Model: ${device['model'] ?? 'unknown'}\n'
      'App Version: ${info?.version ?? 'unknown'}\n'
      'App Build: ${info?.buildNumber ?? 'unknown'}';
  final Uri emailLaunchUri = Uri(
    scheme: 'mailto',
    path: email,
    query:
        'subject=${Uri.encodeComponent('$subject pegma')}'
        '&body=${Uri.encodeComponent(body)}',
  );

  try {
    if (await launchUrl(emailLaunchUri, mode: LaunchMode.externalApplication)) {
      return;
    }
  } on Exception {
    // Copy the address when the platform cannot open a mail app.
  }
  await Clipboard.setData(ClipboardData(text: email));
  if (!context.mounted) return;
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      duration: const Duration(seconds: 5),
      content: Text('email copied to clipboard'),
    ),
  );
}

Future<void> launchLinkUrl(String url) async {
  final Uri uri = Uri.parse(url);
  if (!await launchUrl(uri)) {
    throw Exception('Could not launch $url');
  }
}
